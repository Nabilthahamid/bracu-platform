"""Unit tests for the Postgres-backed stores, using a fake psycopg connection (no database)."""

import pytest

from app.providers import vectorstore
from app.schemas.models import Chunk
from app.services import access


class FakeCursor:
    def __init__(self, log, rows):
        self.log, self.rows = log, rows

    def __enter__(self):
        return self

    def __exit__(self, *a):
        return False

    def execute(self, sql, params=None):
        self.log.append((sql, params))

    def fetchone(self):
        return self.rows[0] if self.rows else None

    def fetchall(self):
        return self.rows


class FakeConn:
    def __init__(self, log, rows):
        self.log, self.rows = log, rows

    def __enter__(self):
        return self

    def __exit__(self, *a):
        return False

    def cursor(self):
        return FakeCursor(self.log, self.rows)


@pytest.fixture
def fake_pg(monkeypatch):
    state = {"log": [], "rows": []}

    def connect(url):
        state["url"] = url
        return FakeConn(state["log"], state["rows"])

    monkeypatch.setattr(vectorstore.psycopg, "connect", connect)
    monkeypatch.setattr(access.psycopg, "connect", connect)
    return state


@pytest.mark.parametrize(
    "row, expected",
    [
        ((True, None), True),
        ((False, None), False),  # newest row is a withdrawal
        ((True, "2026-01-01"), False),  # revoked
        (None, False),  # never asked
    ],
)
def test_pg_consent_newest_row_wins(fake_pg, row, expected):
    fake_pg["rows"] = [row] if row else []
    assert access.PgConsentStore("db://x").has_consent("u", "ai_processing") is expected
    sql, params = fake_pg["log"][0]
    assert "order by granted_at desc" in sql and params == ("u", "ai_processing")


@pytest.mark.parametrize("value", [True, False])
def test_pg_staff(fake_pg, value):
    fake_pg["rows"] = [(value,)]
    assert access.PgStaffStore("db://x").is_staff("u") is value
    assert "ocsar_staff" in fake_pg["log"][0][0]


def test_pg_add_creates_source_once_and_numbers_chunks(fake_pg):
    sid = "c0000000-0000-0000-0000-0000000000aa"
    chunks = [Chunk(sid, "T", "one", [0.1, 0.2]), Chunk(sid, "T", "two", [0.3, 0.4])]
    assert vectorstore.PgVectorStore("db://x").add(chunks) == 2
    sources = [c for c in fake_pg["log"] if "knowledge_sources" in c[0]]
    inserts = [c for c in fake_pg["log"] if "knowledge_chunks" in c[0]]
    assert len(sources) == 1 and len(inserts) == 2
    assert [p[1] for _, p in inserts] == [0, 1]
    assert inserts[0][1][3] == "[0.1,0.2]"


def test_pg_search_maps_rows_and_uses_match_chunks(fake_pg):
    fake_pg["rows"] = [("c0000000-0000-0000-0000-000000000001", "Guide", "text")]
    out = vectorstore.PgVectorStore("db://x").search([0.5, 0.5], 3)
    assert out == [Chunk("c0000000-0000-0000-0000-000000000001", "Guide", "text")]
    assert "match_chunks" in fake_pg["log"][0][0] and fake_pg["log"][0][1][1] == 3

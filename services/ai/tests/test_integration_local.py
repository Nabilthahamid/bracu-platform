"""Integration tests against the LOCAL Supabase stack (`supabase start`, seed data loaded).
Skipped unless RUN_INTEGRATION=1. Run: RUN_INTEGRATION=1 uv run pytest -m integration"""

import os
import uuid

import httpx
import psycopg
import pytest

from app.providers.vectorstore import PgVectorStore
from app.services.access import PgConsentStore, PgStaffStore, verify_token

pytestmark = [
    pytest.mark.integration,
    pytest.mark.skipif(os.getenv("RUN_INTEGRATION") != "1", reason="set RUN_INTEGRATION=1"),
]

DB = os.getenv("DATABASE_URL", "postgresql://postgres:postgres@127.0.0.1:54322/postgres")
API = os.getenv("SUPABASE_URL", "http://127.0.0.1:54321")
STUDENT = "a0000000-0000-0000-0000-000000000001"
STAFF = "a0000000-0000-0000-0000-000000000004"


def vec(i: int, n: int = 1024) -> list[float]:
    v = [0.0] * n
    v[i] = 1.0
    return v


def test_real_es256_login_is_verified():
    key = os.environ["SUPABASE_PUBLISHABLE_KEY"]
    r = httpx.post(
        f"{API}/auth/v1/token?grant_type=password",
        headers={"apikey": key},
        json={"email": "student.one@example.test", "password": "dev-only-password"},
    )
    token = r.json()["access_token"]
    user = verify_token(token, jwks_url=f"{API}/auth/v1/.well-known/jwks.json")
    assert user.id == STUDENT


def test_consent_and_staff_from_real_tables():
    consents = PgConsentStore(DB)
    assert consents.has_consent(STUDENT, "ai_processing") is True
    assert consents.has_consent(STUDENT, "analytics") is False
    assert consents.has_consent("a0000000-0000-0000-0000-000000000002", "ai_processing") is False
    staff = PgStaffStore(DB)
    assert staff.is_staff(STAFF) is True and staff.is_staff(STUDENT) is False


def test_withdrawal_takes_effect_immediately():
    with psycopg.connect(DB, autocommit=True) as conn:
        conn.execute(
            "insert into public.consents (user_id, purpose, policy_version, granted, granted_at) "
            "values (%s, 'ai_processing', 'it', false, now() + interval '1 second')",
            (STUDENT,),
        )
        try:
            assert PgConsentStore(DB).has_consent(STUDENT, "ai_processing") is False
        finally:
            conn.execute("delete from public.consents where policy_version = 'it'")
    assert PgConsentStore(DB).has_consent(STUDENT, "ai_processing") is True


def test_pgvector_roundtrip_returns_nearest_approved_chunk():
    sid = str(uuid.uuid4())
    from app.schemas.models import Chunk

    store = PgVectorStore(DB)
    store.add(
        [Chunk(sid, "IT guide", "alpha text", vec(0)), Chunk(sid, "IT guide", "beta text", vec(1))]
    )
    try:
        top = store.search(vec(1), 1)
        assert top and top[0].text == "beta text" and top[0].source_id == sid
    finally:
        with psycopg.connect(DB, autocommit=True) as conn:
            conn.execute("delete from public.knowledge_chunks where source_id = %s", (sid,))
            conn.execute("delete from public.knowledge_sources where id = %s", (sid,))


def test_draft_source_is_never_returned():
    sid = str(uuid.uuid4())
    with psycopg.connect(DB, autocommit=True) as conn:
        conn.execute(
            "insert into public.knowledge_sources (id, title, approval) values (%s, 'draft', 'draft')",
            (sid,),
        )
        conn.execute(
            "insert into public.knowledge_chunks (source_id, chunk_index, content, embedding) "
            "values (%s, 0, 'secret draft', %s::extensions.vector)",
            (sid, "[" + ",".join(str(x) for x in vec(2)) + "]"),
        )
        try:
            assert all(c.source_id != sid for c in PgVectorStore(DB).search(vec(2), 10))
        finally:
            conn.execute("delete from public.knowledge_chunks where source_id = %s", (sid,))
            conn.execute("delete from public.knowledge_sources where id = %s", (sid,))

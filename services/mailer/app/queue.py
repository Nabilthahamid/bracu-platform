"""The email queue in the database. Only these two SQL functions are used; nothing else is touched."""

from __future__ import annotations

from dataclasses import dataclass
from typing import Protocol

import psycopg
from psycopg.types.json import Jsonb  # noqa: F401  (kept for callers that build payloads)


@dataclass(frozen=True)
class Outbound:
    id: str
    to: str
    template: str
    payload: dict


class Queue(Protocol):
    def claim(self, limit: int) -> list[Outbound]: ...

    def mark(self, message_id: str, ok: bool, error: str | None = None) -> None: ...


class PgQueue:
    def __init__(self, database_url: str) -> None:
        self._url = database_url

    def claim(self, limit: int) -> list[Outbound]:
        with psycopg.connect(self._url, autocommit=True) as conn:
            rows = conn.execute("select * from public.claim_outbound_emails(%s)", (limit,)).fetchall()
        return [Outbound(str(r[0]), r[1], r[2], r[3] or {}) for r in rows]

    def mark(self, message_id: str, ok: bool, error: str | None = None) -> None:
        with psycopg.connect(self._url, autocommit=True) as conn:
            conn.execute("select public.mark_outbound(%s, %s, %s)", (message_id, ok, error))

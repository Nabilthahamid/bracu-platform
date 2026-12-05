"""Vector stores: in-memory (tests) and pgvector (Supabase Postgres)."""

import math
from typing import Protocol

from app.schemas.models import Chunk


class VectorStore(Protocol):
    def add(self, chunks: list[Chunk]) -> int: ...

    def search(self, embedding: list[float], k: int) -> list[Chunk]: ...


def cosine(a: list[float], b: list[float]) -> float:
    dot = sum(x * y for x, y in zip(a, b, strict=True))
    na = math.sqrt(sum(x * x for x in a))
    nb = math.sqrt(sum(y * y for y in b))
    if na == 0 or nb == 0:
        return 0.0
    return dot / (na * nb)


class InMemoryVectorStore:
    def __init__(self) -> None:
        self._chunks: list[Chunk] = []

    def add(self, chunks: list[Chunk]) -> int:
        self._chunks.extend(chunks)
        return len(chunks)

    def search(self, embedding: list[float], k: int) -> list[Chunk]:
        ranked = sorted(self._chunks, key=lambda c: cosine(embedding, c.embedding), reverse=True)
        return ranked[:k]


def _to_pg(vec: list[float]) -> str:
    return "[" + ",".join(repr(float(x)) for x in vec) + "]"


class PgVectorStore:
    """pgvector store. Expects migration 0002 (knowledge_chunks, match_chunks).

    Needs a running Postgres, so it is covered by integration tests only.
    """

    def __init__(self, database_url: str) -> None:
        self._url = database_url

    def add(self, chunks: list[Chunk]) -> int:
        import psycopg

        with psycopg.connect(self._url) as conn, conn.cursor() as cur:
            for c in chunks:
                cur.execute(
                    "insert into public.knowledge_chunks (source_id, title, body, embedding) "
                    "values (%s, %s, %s, %s::vector)",
                    (c.source_id, c.title, c.text, _to_pg(c.embedding)),
                )
        return len(chunks)

    def search(self, embedding: list[float], k: int) -> list[Chunk]:
        import psycopg

        with psycopg.connect(self._url) as conn, conn.cursor() as cur:
            cur.execute("select * from public.match_chunks(%s::vector, %s)", (_to_pg(embedding), k))
            return [Chunk(source_id=r[0], title=r[1], text=r[2]) for r in cur.fetchall()]

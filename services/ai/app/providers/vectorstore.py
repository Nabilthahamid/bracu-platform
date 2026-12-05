"""Vector stores: in-memory (tests) and pgvector (Supabase Postgres, migration 0002)."""

import math
from typing import Protocol

import psycopg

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
    """pgvector store over knowledge_sources / knowledge_chunks.

    `Chunk.source_id` must be a UUID. Documents reaching `add` were already approved by
    staff (see ingest), so their source row is stored as approved. `search` calls
    match_chunks(), which returns approved sources only.
    """

    def __init__(self, database_url: str) -> None:
        self._url = database_url

    def add(self, chunks: list[Chunk]) -> int:
        with psycopg.connect(self._url) as conn, conn.cursor() as cur:
            seen: set[str] = set()
            index: dict[str, int] = {}
            for c in chunks:
                if c.source_id not in seen:
                    seen.add(c.source_id)
                    cur.execute(
                        "insert into public.knowledge_sources (id, kind, title, approval, approved_at, "
                        "last_indexed_at) values (%s, 'ocsar_guide', %s, 'approved', now(), now()) "
                        "on conflict (id) do update set last_indexed_at = now()",
                        (c.source_id, c.title),
                    )
                i = index.get(c.source_id, 0)
                index[c.source_id] = i + 1
                cur.execute(
                    "insert into public.knowledge_chunks (source_id, chunk_index, content, embedding) "
                    "values (%s, %s, %s, %s::extensions.vector)",
                    (c.source_id, i, c.text, _to_pg(c.embedding)),
                )
        return len(chunks)

    def search(self, embedding: list[float], k: int) -> list[Chunk]:
        with psycopg.connect(self._url) as conn, conn.cursor() as cur:
            cur.execute(
                "select source_id, title, content from public.match_chunks(%s::extensions.vector, %s)",
                (_to_pg(embedding), k),
            )
            return [Chunk(source_id=str(r[0]), title=r[1], text=r[2]) for r in cur.fetchall()]

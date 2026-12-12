"""Job `ask_route`: pick alumni for one question. The payload holds ids only."""

from typing import Any, Protocol

import psycopg
from langchain_core.embeddings import Embeddings
from psycopg.types.json import Jsonb

from app.services.access import ConsentStore
from app.services.ask_router import rank


class AskStore(Protocol):
    def route_input(self, question_id: str) -> dict[str, Any] | None: ...
    def complete(self, question_id: str, routes: list[dict[str, Any]]) -> None: ...
    def fail(self, question_id: str, code: str) -> None: ...


class PgAskStore:
    """Calls the service_role-only SQL functions of migration 0030."""

    def __init__(self, database_url: str) -> None:
        self._url = database_url

    def route_input(self, question_id: str) -> dict[str, Any] | None:
        with psycopg.connect(self._url) as conn:
            row = conn.execute("select public.ask_route_input(%s)", (question_id,)).fetchone()
        return row[0] if row else None

    def complete(self, question_id: str, routes: list[dict[str, Any]]) -> None:
        with psycopg.connect(self._url) as conn:
            conn.execute("select public.complete_ask_route(%s, %s)", (question_id, Jsonb(routes)))

    def fail(self, question_id: str, code: str) -> None:
        with psycopg.connect(self._url) as conn:
            conn.execute("select public.fail_ask_route(%s, %s)", (question_id, code))


def make_ask_handler(*, store: AskStore, consents: ConsentStore, embeddings: Embeddings):
    def handle(payload: dict[str, Any]) -> None:
        question = str(payload["question_id"])
        # checked again here: consent may have been withdrawn since the student asked
        if not consents.has_consent(str(payload["user_id"]), "ai_processing"):
            store.fail(question, "consent_required")
            return
        data = store.route_input(question)
        if data is None:  # already handled, or the question was removed
            return
        try:
            routes = rank(data, embeddings)
        except Exception as exc:  # noqa: BLE001 - recorded on the request; the text is never logged
            print(f"ask_route failed: {type(exc).__name__}", flush=True)
            store.fail(question, "model_error")
            return
        store.complete(question, routes)

    return handle

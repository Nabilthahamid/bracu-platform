"""Job handler for `resume_parse`. Runs on the server, after the database function
request_resume_parse() has checked login and consent. Consent is checked again here, because
it may have been withdrawn while the job waited. Resume text is never logged or stored."""

from typing import Any, Protocol

import psycopg
from langchain_core.language_models import BaseChatModel

from app.services.access import ConsentStore
from app.services.resume.errors import ResumeError
from app.services.resume.ocr import OcrProvider
from app.services.resume.pipeline import parse_resume
from app.services.resume.validate import CatalogSkill


class Storage(Protocol):
    def download_object(self, bucket: str, key: str) -> bytes: ...


class ResumeStore(Protocol):
    def skills(self) -> list[CatalogSkill]: ...
    def start(self, suggestion_id: str) -> None: ...
    def complete(self, suggestion_id: str, result: dict[str, Any]) -> None: ...
    def fail(self, suggestion_id: str, code: str) -> None: ...


class PgResumeStore:
    def __init__(self, database_url: str) -> None:
        self._url = database_url

    def skills(self) -> list[CatalogSkill]:
        with psycopg.connect(self._url) as conn:
            rows = conn.execute("select id::text, name from public.skills").fetchall()
        return [CatalogSkill(r[0], r[1]) for r in rows]

    def start(self, suggestion_id: str) -> None:
        with psycopg.connect(self._url) as conn:
            conn.execute("select public.start_resume_parse(%s)", (suggestion_id,))

    def complete(self, suggestion_id: str, result: dict[str, Any]) -> None:
        from psycopg.types.json import Jsonb

        with psycopg.connect(self._url) as conn:
            conn.execute(
                "select public.complete_resume_parse(%s, %s)", (suggestion_id, Jsonb(result))
            )

    def fail(self, suggestion_id: str, code: str) -> None:
        with psycopg.connect(self._url) as conn:
            conn.execute("select public.fail_resume_parse(%s, %s)", (suggestion_id, code))


def make_resume_handler(
    *,
    storage: Storage,
    store: ResumeStore,
    consents: ConsentStore,
    ocr: OcrProvider,
    llm: BaseChatModel,
):
    def handle(payload: dict[str, Any]) -> None:
        suggestion = str(payload["suggestion_id"])
        try:
            if not consents.has_consent(str(payload["user_id"]), "ai_processing"):
                store.fail(suggestion, "consent_missing")
                return
            store.start(suggestion)
            data = storage.download_object(payload["bucket"], payload["key"])
            result = parse_resume(data, payload["mime"], ocr=ocr, llm=llm, catalogue=store.skills())
            store.complete(suggestion, result)
        except ResumeError as exc:
            store.fail(suggestion, exc.code)
        except Exception as exc:  # noqa: BLE001 - never leave a suggestion stuck in "running"
            store.fail(suggestion, type(exc).__name__[:50])

    return handle

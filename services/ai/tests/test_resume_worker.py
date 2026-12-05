from typing import Any

from app.config import Settings
from app.providers.factory import build_resume_llm
from app.services.access import InMemoryConsentStore
from app.services.resume.errors import ResumeError
from app.services.resume.extract import PDF
from app.services.resume.ocr import NoOcr, build_ocr
from app.services.resume.validate import CatalogSkill
from app.workers.resume_job import make_resume_handler
from tests.resume_helpers import RESUME, FakeOcr, ScriptedLLM, make_pdf

PAYLOAD = {
    "suggestion_id": "sg1",
    "user_id": "u1",
    "bucket": "user-files",
    "key": "u1/resume/a.pdf",
    "mime": PDF,
}


class FakeStorage:
    def __init__(self, data: bytes | Exception) -> None:
        self.data = data
        self.calls: list[tuple[str, str]] = []

    def download_object(self, bucket: str, key: str) -> bytes:
        self.calls.append((bucket, key))
        if isinstance(self.data, Exception):
            raise self.data
        return self.data


class FakeStore:
    def __init__(self) -> None:
        self.events: list[tuple[str, Any]] = []

    def skills(self):
        return [CatalogSkill("s1", "Python")]

    def start(self, suggestion_id):
        self.events.append(("start", suggestion_id))

    def complete(self, suggestion_id, result):
        self.events.append(("complete", result))

    def fail(self, suggestion_id, code):
        self.events.append(("fail", code))


def handler(storage, store, consent=True, llm=None, ocr=None):
    consents = InMemoryConsentStore({("u1", "ai_processing")} if consent else set())
    return make_resume_handler(
        storage=storage,
        store=store,
        consents=consents,
        ocr=ocr or FakeOcr(),
        llm=llm or ScriptedLLM(responses=["x"]),
    )


def test_a_good_job_stores_the_suggestions():
    store = FakeStore()
    storage = FakeStorage(make_pdf(RESUME))
    handler(storage, store)(PAYLOAD)
    assert storage.calls == [("user-files", "u1/resume/a.pdf")]
    assert [e[0] for e in store.events] == ["start", "complete"]
    assert store.events[1][1]["education"][0]["institution"] == "BRAC University"


def test_no_consent_means_the_file_is_never_downloaded():
    store, storage = FakeStore(), FakeStorage(make_pdf(RESUME))
    handler(storage, store, consent=False)(PAYLOAD)
    assert storage.calls == []
    assert store.events == [("fail", "consent_missing")]


def test_a_known_failure_is_stored_as_its_code():
    store = FakeStore()
    handler(FakeStorage(b"not a pdf"), store)(PAYLOAD)
    assert store.events[-1] == ("fail", "unreadable_file")


def test_an_unexpected_error_never_leaves_the_job_stuck():
    store = FakeStore()
    handler(FakeStorage(ConnectionError("storage down")), store)(PAYLOAD)
    assert store.events[-1] == ("fail", "ConnectionError")


def test_model_down_is_reported_not_retried_forever():
    class Down(ScriptedLLM):
        def _call(self, *a, **k):
            raise ConnectionError("ollama down")

    store = FakeStore()
    handler(FakeStorage(make_pdf(RESUME)), store, llm=Down(responses=["x"]))(PAYLOAD)
    assert store.events[-1] == ("fail", "model_unavailable")


def test_resume_llm_defaults_to_a_fake_and_ollama_is_built_lazily():
    assert build_resume_llm(Settings()).invoke("hi").content == "{}"
    llm = build_resume_llm(Settings(resume_llm="ollama", ollama_model="m"))
    assert type(llm).__name__ == "ChatOllama"


def test_no_ocr_engine_is_a_typed_failure_and_build_ocr_never_raises():
    try:
        NoOcr().image_to_text(b"x")
    except ResumeError as e:
        assert e.code == "ocr_unavailable"
    assert build_ocr() is not None

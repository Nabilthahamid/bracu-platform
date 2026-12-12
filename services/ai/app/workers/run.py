"""Worker process: `python -m app.workers.run`. Polls the job queue and runs the handlers."""

import time

from app.config import get_settings
from app.providers.factory import (
    build_ask_embeddings,
    build_chat_model,
    build_resume_llm,
    build_study_llm,
)
from app.services.access import PgConsentStore
from app.services.resume.ocr import build_ocr
from app.workers.ask_job import PgAskStore, make_ask_handler
from app.workers.classroom_job import (
    PgClassroomStore,
    make_grade_handler,
    make_quiz_handler,
    make_study_handler,
)
from app.workers.jobs import PgJobQueue, SupabaseAdmin, make_handlers, run_once
from app.workers.resume_job import PgResumeStore, make_resume_handler


def main() -> None:
    s = get_settings()
    if not (s.database_url and s.supabase_url and s.supabase_service_role_key):
        raise SystemExit("DATABASE_URL, SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY are required")
    admin = SupabaseAdmin(s.supabase_url, s.supabase_service_role_key)
    handlers = make_handlers(admin)
    llm = build_resume_llm(s)
    handlers["resume_parse"] = make_resume_handler(
        storage=admin,
        store=PgResumeStore(s.database_url),
        consents=PgConsentStore(s.database_url),
        ocr=build_ocr(),
        llm=llm,
    )
    classroom = {
        "store": PgClassroomStore(s.database_url),
        "consents": PgConsentStore(s.database_url),
        "llm": build_chat_model(s),
        "settings": s,
    }
    handlers["ai_grade_draft"] = make_grade_handler(**classroom)
    handlers["ai_quiz_draft"] = make_quiz_handler(**classroom)
    handlers["ai_study_ask"] = make_study_handler(**{**classroom, "llm": build_study_llm(s)})
    handlers["ask_route"] = make_ask_handler(
        store=PgAskStore(s.database_url),
        consents=PgConsentStore(s.database_url),
        embeddings=build_ask_embeddings(s),
    )
    if s.resume_llm == "ollama":
        try:  # load the model now, so the first resume does not pay the start-up time
            llm.invoke("{}")
        except Exception as exc:  # noqa: BLE001 - a warm-up failure must not stop the worker
            print(f"warm-up failed: {type(exc).__name__}", flush=True)
    queue = PgJobQueue(s.database_url)
    print("worker started", flush=True)
    while True:
        if not run_once(queue, handlers):
            time.sleep(2)


if __name__ == "__main__":
    main()

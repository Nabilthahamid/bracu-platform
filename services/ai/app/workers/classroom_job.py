"""Job handlers for the classroom AI (L4): `ai_grade_draft`, `ai_quiz_draft`, `ai_study_ask`.

Each runs on the server after a SQL function checked login, class role, class setting, consent and the
daily limit. Consent is checked again here, because it may have been withdrawn while the job waited.
Only a code is stored on failure. A student's answer, a topic or a question is never logged."""

from dataclasses import dataclass
from typing import Any, Protocol

import psycopg
from langchain_core.language_models import BaseChatModel
from psycopg.rows import dict_row
from psycopg.types.json import Jsonb

from app.config import Settings
from app.services.access import ConsentStore
from app.services.classroom_grader import GradeError, GradeInput, RubricLine, draft_grade
from app.services.classroom_quiz import QuizError, QuizInput, draft_questions
from app.services.classroom_study import Source, answer_question


@dataclass
class StudyInput:
    user_id: str
    enabled: bool
    question: str
    sources: list[Source]


class ClassroomStore(Protocol):
    """What the handlers need from the database. A fake in tests; Postgres in production."""

    def grade_input(self, draft_id: str) -> dict[str, Any] | None: ...
    def grade_start(self, draft_id: str) -> None: ...
    def grade_done(self, draft_id: str, d: dict[str, Any], model: str) -> None: ...
    def grade_fail(self, draft_id: str, code: str) -> None: ...
    def quiz_input(self, draft_id: str) -> dict[str, Any] | None: ...
    def quiz_start(self, draft_id: str) -> None: ...
    def quiz_done(self, draft_id: str, questions: list[dict], model: str) -> None: ...
    def quiz_fail(self, draft_id: str, code: str) -> None: ...
    def study_input(self, ask_id: str) -> StudyInput | None: ...
    def study_start(self, ask_id: str) -> None: ...
    def study_done(self, ask_id: str, answer: str, sources: list[str]) -> None: ...
    def study_fail(self, ask_id: str, code: str) -> None: ...


class PgClassroomStore:
    """Calls the service_role-only SQL functions of migration 0028."""

    def __init__(self, database_url: str) -> None:
        self._url = database_url

    def _one(self, sql: str, args: tuple) -> dict[str, Any] | None:
        with psycopg.connect(self._url, row_factory=dict_row) as conn:
            return conn.execute(sql, args).fetchone()

    def _run(self, sql: str, args: tuple) -> None:
        with psycopg.connect(self._url) as conn:
            conn.execute(sql, args)

    def grade_input(self, draft_id: str) -> dict[str, Any] | None:
        return self._one("select * from public.ai_grade_input(%s)", (draft_id,))

    def grade_start(self, draft_id: str) -> None:
        self._run("select public.start_ai_grade(%s)", (draft_id,))

    def grade_done(self, draft_id: str, d: dict[str, Any], model: str) -> None:
        self._run(
            "select public.complete_ai_grade(%s::uuid, %s::numeric, %s::text, %s::jsonb, %s::text[], %s::text)",
            (draft_id, d["points"], d["feedback"], Jsonb(d["rubric_scores"]), d["flags"], model),
        )

    def grade_fail(self, draft_id: str, code: str) -> None:
        self._run("select public.fail_ai_grade(%s, %s)", (draft_id, code))

    def quiz_input(self, draft_id: str) -> dict[str, Any] | None:
        return self._one("select * from public.ai_quiz_input(%s)", (draft_id,))

    def quiz_start(self, draft_id: str) -> None:
        self._run("select public.start_ai_quiz(%s)", (draft_id,))

    def quiz_done(self, draft_id: str, questions: list[dict], model: str) -> None:
        self._run("select public.complete_ai_quiz(%s, %s, %s)", (draft_id, Jsonb(questions), model))

    def quiz_fail(self, draft_id: str, code: str) -> None:
        self._run("select public.fail_ai_quiz(%s, %s)", (draft_id, code))

    def study_input(self, ask_id: str) -> StudyInput | None:
        with psycopg.connect(self._url, row_factory=dict_row) as conn:
            rows = conn.execute("select * from public.ai_study_input(%s)", (ask_id,)).fetchall()
        if not rows:
            return None
        first = rows[0]
        return StudyInput(
            str(first["user_id"]),
            bool(first["enabled"]),
            first["question"],
            [Source(r["title"], r["body"]) for r in rows if r["title"] and r["body"]],
        )

    def study_start(self, ask_id: str) -> None:
        self._run("select public.start_ai_study(%s)", (ask_id,))

    def study_done(self, ask_id: str, answer: str, sources: list[str]) -> None:
        self._run(
            "select public.complete_ai_study(%s, %s, %s)",
            (ask_id, answer, Jsonb([{"title": t} for t in sources])),
        )

    def study_fail(self, ask_id: str, code: str) -> None:
        self._run("select public.fail_ai_study(%s, %s)", (ask_id, code))

    def owner(self, kind: str, row_id: str) -> str | None:
        """Who asked for this row. Used by the HTTP router to refuse someone else's request."""
        table, col = {
            "grade": ("ai_grade_drafts", "requested_by"),
            "quiz": ("ai_quiz_drafts", "requested_by"),
            "study": ("ai_study_asks", "user_id"),
        }[kind]
        row = self._one(f"select {col}::text as o from public.{table} where id = %s", (row_id,))
        return row["o"] if row else None


def _model_name(llm: BaseChatModel) -> str:
    return type(llm).__name__[:80]


def make_grade_handler(*, store: ClassroomStore, consents: ConsentStore, llm: BaseChatModel, settings: Settings):
    def handle(payload: dict[str, Any]) -> None:
        draft = str(payload["draft_id"])
        row = store.grade_input(draft)
        if row is None:  # no longer waiting (decided, failed or gone): nothing to do
            return
        try:
            if not row["enabled"]:
                store.grade_fail(draft, "disabled")
                return
            if not consents.has_consent(str(row["requested_by"]), "ai_grading"):
                store.grade_fail(draft, "consent_missing")
                return
            store.grade_start(draft)
            inp = GradeInput(
                title=row["title"],
                instructions=row["instructions"] or "",
                max_points=float(row["max_points"]),
                rubric=[RubricLine(r["label"], float(r["max_points"])) for r in (row["rubric"] or [])],
                answer=row["answer"] or "",
            )
            d = draft_grade(
                llm,
                inp,
                max_chars=settings.classroom_max_answer_chars,
                max_feedback=settings.classroom_max_feedback_chars,
            )
            store.grade_done(
                draft,
                {"points": d.points, "feedback": d.feedback, "rubric_scores": d.rubric_scores, "flags": d.flags},
                _model_name(llm),
            )
        except GradeError as exc:
            store.grade_fail(draft, exc.code)
        except Exception as exc:  # noqa: BLE001 - never leave a draft stuck; store only the error type
            store.grade_fail(draft, type(exc).__name__[:50])

    return handle


def make_quiz_handler(*, store: ClassroomStore, consents: ConsentStore, llm: BaseChatModel, settings: Settings):
    def handle(payload: dict[str, Any]) -> None:
        draft = str(payload["draft_id"])
        row = store.quiz_input(draft)
        if row is None:
            return
        try:
            if not row["enabled"]:
                store.quiz_fail(draft, "disabled")
                return
            if not consents.has_consent(str(row["requested_by"]), "ai_grading"):
                store.quiz_fail(draft, "consent_missing")
                return
            store.quiz_start(draft)
            qs = draft_questions(
                llm,
                QuizInput(row["topic"], int(row["wanted_count"]), row["wanted_kind"], row.get("source")),
                limit=settings.classroom_max_questions,
            )
            store.quiz_done(draft, qs, _model_name(llm))
        except QuizError as exc:
            store.quiz_fail(draft, exc.code)
        except Exception as exc:  # noqa: BLE001
            store.quiz_fail(draft, type(exc).__name__[:50])

    return handle


def make_study_handler(*, store: ClassroomStore, consents: ConsentStore, llm: BaseChatModel, settings: Settings):
    def handle(payload: dict[str, Any]) -> None:
        ask = str(payload["ask_id"])
        inp = store.study_input(ask)
        if inp is None:
            return
        try:
            if not inp.enabled:
                store.study_fail(ask, "disabled")
                return
            if not consents.has_consent(inp.user_id, "ai_processing"):
                store.study_fail(ask, "consent_missing")
                return
            store.study_start(ask)
            r = answer_question(llm, inp.question, inp.sources, settings.classroom_study_top_k)
            store.study_done(ask, r.answer, r.sources)
        except Exception as exc:  # noqa: BLE001
            store.study_fail(ask, type(exc).__name__[:50])

    return handle

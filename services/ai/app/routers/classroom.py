"""Classroom AI over HTTP (L4). Each call runs the same handler the worker runs, for a request the
signed-in person made through SQL (which already checked class role, setting, consent and daily limit).
The handler checks consent again. Someone else's request is a 404, never a hint that it exists."""

from typing import Literal

from fastapi import APIRouter, HTTPException, Request
from pydantic import BaseModel

from app.routers.deps import CurrentUser
from app.workers.classroom_job import (
    make_grade_handler,
    make_quiz_handler,
    make_study_handler,
)

router = APIRouter(prefix="/v1/classroom")


class RunRequest(BaseModel):
    id: str


class RunResponse(BaseModel):
    ok: bool = True


def _run(kind: Literal["grade", "quiz", "study"], body: RunRequest, request: Request, user) -> RunResponse:
    deps = request.app.state.deps
    store = deps.classroom
    if store is None:
        raise HTTPException(status_code=503, detail="classroom AI is not configured")
    if store.owner(kind, body.id) != user.id:
        raise HTTPException(status_code=404, detail="not found")
    common = {"store": store, "consents": deps.consents, "llm": deps.llm, "settings": deps.settings}
    if kind == "grade":
        make_grade_handler(**common)({"draft_id": body.id, "user_id": user.id})
    elif kind == "quiz":
        make_quiz_handler(**common)({"draft_id": body.id, "user_id": user.id})
    else:
        make_study_handler(**common)({"ask_id": body.id, "user_id": user.id})
    return RunResponse()


@router.post("/grade-draft", response_model=RunResponse)
def grade_draft(body: RunRequest, request: Request, user: CurrentUser) -> RunResponse:
    return _run("grade", body, request, user)


@router.post("/quiz-draft", response_model=RunResponse)
def quiz_draft(body: RunRequest, request: Request, user: CurrentUser) -> RunResponse:
    return _run("quiz", body, request, user)


@router.post("/study-ask", response_model=RunResponse)
def study_ask(body: RunRequest, request: Request, user: CurrentUser) -> RunResponse:
    return _run("study", body, request, user)

from fastapi import APIRouter, HTTPException, Request

from app.routers.deps import CurrentUser
from app.schemas.models import AskRequest, AskResponse

router = APIRouter(prefix="/v1/assistant")


@router.post("/ask", response_model=AskResponse)
def ask(body: AskRequest, request: Request, user: CurrentUser) -> AskResponse:
    deps = request.app.state.deps
    state = deps.graph.invoke({"user_id": user.id, "question": body.question})
    refusal = state.get("refusal")
    if refusal == "no_consent":
        raise HTTPException(status_code=403, detail="ai_processing consent required")
    if refusal == "limit":
        raise HTTPException(status_code=429, detail="daily AI limit reached")
    return AskResponse(
        answer=state["answer"],
        citations=state["citations"],
        dropped_suspicious=state.get("dropped", 0),
    )

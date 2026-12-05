from fastapi import APIRouter, HTTPException, Request

from app.routers.deps import CurrentUser
from app.schemas.models import IngestRequest, IngestResponse
from app.services.ingest import ingest_documents

router = APIRouter(prefix="/v1/admin")


@router.post("/ingest", response_model=IngestResponse)
def ingest(body: IngestRequest, request: Request, user: CurrentUser) -> IngestResponse:
    deps = request.app.state.deps
    if not deps.staff.is_staff(user.id):
        raise HTTPException(status_code=403, detail="staff only")
    return ingest_documents(body.documents, deps.embeddings, deps.store)

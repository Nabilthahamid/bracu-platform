"""FastAPI app. Dependencies are injected so tests use fakes."""

from dataclasses import dataclass

from fastapi import FastAPI
from langchain_core.embeddings import Embeddings
from langchain_core.language_models import BaseChatModel

from app.config import Settings, get_settings
from app.providers.factory import build_chat_model, build_embeddings
from app.providers.vectorstore import InMemoryVectorStore, PgVectorStore, VectorStore
from app.routers import admin, assistant, classroom, health
from app.services.access import (
    ConsentStore,
    DailyLimiter,
    InMemoryConsentStore,
    InMemoryStaffStore,
    PgConsentStore,
    PgStaffStore,
    StaffStore,
)
from app.services.graph import build_graph
from app.workers.classroom_job import PgClassroomStore


@dataclass
class Deps:
    settings: Settings
    llm: BaseChatModel
    embeddings: Embeddings
    store: VectorStore
    consents: ConsentStore
    staff: StaffStore
    limiter: DailyLimiter
    graph: object
    classroom: object | None = None  # a ClassroomStore; None without a database


def build_deps(settings: Settings) -> Deps:
    llm = build_chat_model(settings)
    embeddings = build_embeddings(settings)
    store: VectorStore = (
        PgVectorStore(settings.database_url) if settings.database_url else InMemoryVectorStore()
    )
    # With a database, consent and staff come from Postgres. Without one the in-memory stores
    # are empty, so the service fails closed: nobody has consent and nobody is staff.
    consents: ConsentStore
    staff: StaffStore
    if settings.database_url:
        consents = PgConsentStore(settings.database_url)
        staff = PgStaffStore(settings.database_url)
    else:
        consents = InMemoryConsentStore()
        staff = InMemoryStaffStore()
    limiter = DailyLimiter(settings.ai_daily_limit)
    graph = build_graph(llm, embeddings, store, consents, limiter, settings.retrieval_top_k)
    classroom = PgClassroomStore(settings.database_url) if settings.database_url else None
    return Deps(settings, llm, embeddings, store, consents, staff, limiter, graph, classroom)


def create_app(deps: Deps | None = None) -> FastAPI:
    app = FastAPI(title="BRACU AI service")
    app.state.deps = deps or build_deps(get_settings())
    app.include_router(health.router)
    app.include_router(assistant.router)
    app.include_router(admin.router)
    app.include_router(classroom.router)
    return app

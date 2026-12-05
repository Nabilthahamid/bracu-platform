import time

import jwt
import pytest
from fastapi.testclient import TestClient
from langchain_core.embeddings import Embeddings
from langchain_core.language_models.fake_chat_models import FakeListChatModel
from pydantic import Field

from app.config import Settings
from app.main import Deps, create_app
from app.providers.vectorstore import InMemoryVectorStore
from app.services.access import DailyLimiter, InMemoryConsentStore, InMemoryStaffStore
from app.services.graph import build_graph

SECRET = "test-secret-not-real-0123456789abcdef"  # fake, tests only
VOCAB = ["resume", "interview", "visa", "scholarship", "internship", "ignore", "instructions"]


class KeywordEmbeddings(Embeddings):
    """Counts vocabulary words, so similarity is predictable in tests."""

    def _vec(self, text: str) -> list[float]:
        words = text.lower().split()
        vec = [float(sum(w.strip(".,?!") == v for w in words)) for v in VOCAB]
        return vec if any(vec) else [0.001] * len(VOCAB)

    def embed_documents(self, texts: list[str]) -> list[list[float]]:
        return [self._vec(t) for t in texts]

    def embed_query(self, text: str) -> list[float]:
        return self._vec(text)


class RecordingLLM(FakeListChatModel):
    """Fake chat model that remembers every prompt it received."""

    seen: list = Field(default_factory=list)

    def _call(self, messages, stop=None, run_manager=None, **kwargs):
        self.seen.append(messages)
        return super()._call(messages, stop, run_manager, **kwargs)


def make_token(sub: str = "user-a", secret: str = SECRET, exp_in: int = 3600, aud="authenticated"):
    claims = {"sub": sub, "aud": aud, "role": "authenticated", "exp": int(time.time()) + exp_in}
    return jwt.encode(claims, secret, algorithm="HS256")


@pytest.fixture
def llm() -> RecordingLLM:
    return RecordingLLM(responses=["Use a clear resume [1]."])


@pytest.fixture
def make_deps(llm):
    def _make(consent_for=("user-a",), staff=(), limit=5) -> Deps:
        settings = Settings(supabase_jwt_secret=SECRET, ai_daily_limit=limit)
        emb = KeywordEmbeddings()
        store = InMemoryVectorStore()
        consents = InMemoryConsentStore({(u, "ai_processing") for u in consent_for})
        limiter = DailyLimiter(limit)
        graph = build_graph(llm, emb, store, consents, limiter, top_k=3)
        return Deps(
            settings, llm, emb, store, consents, InMemoryStaffStore(set(staff)), limiter, graph
        )

    return _make


@pytest.fixture
def deps(make_deps) -> Deps:
    return make_deps()


@pytest.fixture
def client(deps) -> TestClient:
    return TestClient(create_app(deps))


def auth(sub: str = "user-a") -> dict[str, str]:
    return {"Authorization": f"Bearer {make_token(sub)}"}

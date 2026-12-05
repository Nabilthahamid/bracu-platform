"""RAG retrieval."""

from langchain_core.embeddings import Embeddings

from app.providers.vectorstore import VectorStore
from app.schemas.models import Chunk


def retrieve(question: str, embeddings: Embeddings, store: VectorStore, k: int) -> list[Chunk]:
    return store.search(embeddings.embed_query(question), k)

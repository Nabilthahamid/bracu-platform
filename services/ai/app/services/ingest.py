"""RAG ingestion: split approved documents, embed, store."""

from langchain_core.embeddings import Embeddings
from langchain_text_splitters import RecursiveCharacterTextSplitter

from app.providers.vectorstore import VectorStore
from app.schemas.models import Chunk, IngestDocument, IngestResponse


def ingest_documents(
    docs: list[IngestDocument],
    embeddings: Embeddings,
    store: VectorStore,
    chunk_size: int = 500,
    chunk_overlap: int = 50,
) -> IngestResponse:
    splitter = RecursiveCharacterTextSplitter(chunk_size=chunk_size, chunk_overlap=chunk_overlap)
    approved = [d for d in docs if d.approved]
    skipped = len(docs) - len(approved)
    chunks: list[Chunk] = []
    for doc in approved:
        for piece in splitter.split_text(doc.text):
            chunks.append(Chunk(source_id=doc.source_id, title=doc.title, text=piece))
    if chunks:
        vectors = embeddings.embed_documents([c.text for c in chunks])
        for c, v in zip(chunks, vectors, strict=True):
            c.embedding = v
        store.add(chunks)
    return IngestResponse(chunks_stored=len(chunks), skipped_unapproved=skipped)

"""Request and response types."""

from dataclasses import dataclass, field

from pydantic import BaseModel, Field


class AskRequest(BaseModel):
    question: str = Field(min_length=1, max_length=2000)


class Citation(BaseModel):
    source_id: str
    title: str
    snippet: str


class AskResponse(BaseModel):
    answer: str
    citations: list[Citation]
    dropped_suspicious: int = 0


class IngestDocument(BaseModel):
    source_id: str = Field(min_length=1)
    title: str = Field(min_length=1)
    text: str = Field(min_length=1)
    approved: bool = False


class IngestRequest(BaseModel):
    documents: list[IngestDocument] = Field(min_length=1)


class IngestResponse(BaseModel):
    chunks_stored: int
    skipped_unapproved: int


@dataclass(frozen=True)
class User:
    id: str
    role: str = "authenticated"


@dataclass
class Chunk:
    source_id: str
    title: str
    text: str
    embedding: list[float] = field(default_factory=list)

"""Settings, read from environment variables only. No secret has a default value."""

from functools import lru_cache
from typing import Literal

from pydantic import Field
from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    model_config = SettingsConfigDict(env_file=None, extra="ignore")

    ai_provider: Literal["fake", "bedrock"] = "fake"
    aws_region: str = "ap-southeast-1"
    bedrock_model_id: str = ""
    bedrock_embedding_model_id: str = "amazon.titan-embed-text-v2:0"
    embedding_dimensions: int = Field(default=1024, gt=0)
    # Resume reading runs on a local model by default, so resumes never leave the machine.
    resume_llm: Literal["fake", "ollama", "bedrock"] = "fake"
    ollama_base_url: str = "http://127.0.0.1:11434"
    ollama_model: str = "qwen2.5:7b"
    # F3 Ask Router matching. "ollama" is local, so no question or profile text leaves the machine.
    ask_embeddings: Literal["fake", "ollama", "bedrock"] = "fake"
    ollama_embedding_model: str = "mxbai-embed-large"
    ai_daily_limit: int = Field(default=20, gt=0)
    retrieval_top_k: int = Field(default=4, gt=0)
    # Classroom AI (L4). The daily limits per person live in SQL (public.l4_limit) because the database
    # counts every request; these are the size caps applied here before a model is called.
    classroom_max_answer_chars: int = Field(default=8000, gt=0)
    classroom_max_feedback_chars: int = Field(default=1500, gt=0)
    classroom_max_questions: int = Field(default=10, gt=0)
    classroom_study_top_k: int = Field(default=4, gt=0)
    # Study helper only. "ollama" is local, so no question or lesson text leaves the machine.
    # "default" follows ai_provider. Grade and quiz drafts always follow ai_provider.
    study_llm: Literal["default", "ollama"] = "default"
    # Grade and quiz drafts. "ollama" runs them on the local model (JSON output); "default" follows ai_provider.
    drafts_llm: Literal["default", "ollama"] = "default"
    supabase_jwt_secret: str = ""
    supabase_jwks_url: str = ""
    database_url: str = ""
    supabase_url: str = ""
    supabase_service_role_key: str = ""  # server only; never in the app or git


@lru_cache
def get_settings() -> Settings:
    return Settings()

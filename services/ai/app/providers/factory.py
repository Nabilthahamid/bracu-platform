"""Build the chat model and embeddings from settings. Bedrock is imported lazily."""

from langchain_core.embeddings import DeterministicFakeEmbedding, Embeddings
from langchain_core.language_models import BaseChatModel
from langchain_core.language_models.fake_chat_models import FakeListChatModel

from app.config import Settings


def build_chat_model(settings: Settings) -> BaseChatModel:
    if settings.ai_provider == "bedrock":
        if not settings.bedrock_model_id:
            raise ValueError("BEDROCK_MODEL_ID is required when AI_PROVIDER=bedrock")
        from langchain_aws import ChatBedrockConverse

        return ChatBedrockConverse(
            model=settings.bedrock_model_id,
            region_name=settings.aws_region,
            temperature=0.2,
            max_tokens=800,
        )
    return FakeListChatModel(responses=["This is a fake answer."])


def build_study_llm(settings: Settings) -> BaseChatModel:
    """Model for the class study helper."""
    if settings.study_llm == "ollama":
        from langchain_ollama import ChatOllama

        return ChatOllama(
            model=settings.ollama_model,
            base_url=settings.ollama_base_url,
            temperature=0,
            keep_alive="12h",
            num_predict=500,
            num_ctx=4096,
        )
    return build_chat_model(settings)


def build_drafts_llm(settings: Settings) -> BaseChatModel:
    """Model for grade and quiz drafts. "ollama" is local, so no student answer leaves the machine."""
    if settings.drafts_llm == "ollama":
        from langchain_ollama import ChatOllama

        return ChatOllama(
            model=settings.ollama_model,
            base_url=settings.ollama_base_url,
            temperature=0,
            format="json",
            keep_alive="12h",
            num_predict=900,
            num_ctx=4096,
        )
    return build_chat_model(settings)


def build_embeddings(settings: Settings) -> Embeddings:
    if settings.ai_provider == "bedrock":
        from langchain_aws import BedrockEmbeddings

        return BedrockEmbeddings(
            model_id=settings.bedrock_embedding_model_id,
            region_name=settings.aws_region,
            model_kwargs={"dimensions": settings.embedding_dimensions},
        )
    return DeterministicFakeEmbedding(size=settings.embedding_dimensions)


def build_resume_llm(settings: Settings) -> BaseChatModel:
    """Model for resume reading. "ollama" is local, so no resume text goes to another server."""
    if settings.resume_llm == "ollama":
        from langchain_ollama import ChatOllama

        return ChatOllama(
            model=settings.ollama_model,
            base_url=settings.ollama_base_url,
            temperature=0,
            format="json",
            keep_alive="12h",  # keep the model in memory between resumes
            num_predict=700,  # a resume's JSON is short; this also caps the time taken
            num_ctx=4096,
        )
    if settings.resume_llm == "bedrock":
        return build_chat_model(settings.model_copy(update={"ai_provider": "bedrock"}))
    return FakeListChatModel(responses=["{}"])


def build_ask_embeddings(settings: Settings) -> Embeddings:
    """Embeddings for the Ask Router."""
    if settings.ask_embeddings == "ollama":
        from langchain_ollama import OllamaEmbeddings

        return OllamaEmbeddings(model=settings.ollama_embedding_model, base_url=settings.ollama_base_url)
    if settings.ask_embeddings == "bedrock":
        return build_embeddings(settings.model_copy(update={"ai_provider": "bedrock"}))
    return DeterministicFakeEmbedding(size=settings.embedding_dimensions)

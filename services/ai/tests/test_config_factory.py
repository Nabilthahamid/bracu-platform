import pytest
from langchain_core.embeddings import DeterministicFakeEmbedding

from app.config import Settings, get_settings
from app.providers.factory import build_chat_model, build_drafts_llm, build_embeddings


def test_defaults_are_safe():
    s = Settings()
    assert s.ai_provider == "fake"
    assert s.supabase_jwt_secret == ""
    assert s.embedding_dimensions == 1024


def test_settings_read_environment(monkeypatch):
    monkeypatch.setenv("AI_DAILY_LIMIT", "7")
    monkeypatch.setenv("AI_PROVIDER", "bedrock")
    s = Settings()
    assert s.ai_daily_limit == 7 and s.ai_provider == "bedrock"


def test_invalid_limit_rejected():
    with pytest.raises(ValueError):
        Settings(ai_daily_limit=0)


def test_get_settings_is_cached():
    get_settings.cache_clear()
    assert get_settings() is get_settings()


def test_fake_provider_models():
    s = Settings(embedding_dimensions=8)
    assert build_chat_model(s).invoke("hi").content == "This is a fake answer."
    emb = build_embeddings(s)
    assert isinstance(emb, DeterministicFakeEmbedding)
    assert len(emb.embed_query("x")) == 8


def test_bedrock_requires_model_id():
    with pytest.raises(ValueError, match="BEDROCK_MODEL_ID"):
        build_chat_model(Settings(ai_provider="bedrock"))


def test_bedrock_models_are_configured_without_network(monkeypatch):
    monkeypatch.setenv("AWS_ACCESS_KEY_ID", "fake")
    monkeypatch.setenv("AWS_SECRET_ACCESS_KEY", "fake")
    s = Settings(
        ai_provider="bedrock", bedrock_model_id="some.model-id", aws_region="ap-southeast-1"
    )
    chat = build_chat_model(s)
    emb = build_embeddings(s)
    assert type(chat).__name__ == "ChatBedrockConverse"
    assert chat.model_id == "some.model-id"
    assert type(emb).__name__ == "BedrockEmbeddings"
    assert emb.model_id == "amazon.titan-embed-text-v2:0"
    assert emb.model_kwargs == {"dimensions": 1024}


def test_study_helper_uses_ollama_only_when_asked():
    from app.config import Settings
    from app.providers.factory import build_chat_model, build_study_llm

    assert type(build_study_llm(Settings())) is type(build_chat_model(Settings()))
    assert type(build_study_llm(Settings(study_llm="ollama"))).__name__ == "ChatOllama"
    # grade and quiz drafts are not switched by this setting
    assert type(build_chat_model(Settings(study_llm="ollama"))).__name__ == "FakeListChatModel"


def test_drafts_llm_follows_the_provider_by_default() -> None:
    assert build_drafts_llm(Settings()).invoke("hi").content == "This is a fake answer."


def test_drafts_llm_can_be_the_local_model() -> None:
    llm = build_drafts_llm(Settings(drafts_llm="ollama", ollama_model="qwen2.5:7b"))
    assert type(llm).__name__ == "ChatOllama"
    assert llm.model == "qwen2.5:7b"

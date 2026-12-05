from datetime import date, timedelta

import pytest

from app.services.access import (
    AuthError,
    DailyLimiter,
    InMemoryConsentStore,
    InMemoryStaffStore,
    verify_token,
)
from tests.conftest import SECRET, make_token


def test_valid_token():
    user = verify_token(make_token("u1"), SECRET)
    assert user.id == "u1" and user.role == "authenticated"


@pytest.mark.parametrize(
    "token",
    [
        make_token(exp_in=-10),
        make_token(secret="another-secret-0123456789abcdefghij"),
        make_token(aud="other"),
        "not-a-token",
    ],
    ids=["expired", "wrong-secret", "wrong-audience", "garbage"],
)
def test_bad_tokens_rejected(token):
    with pytest.raises(AuthError):
        verify_token(token, SECRET)


def test_token_without_subject_rejected():
    import jwt

    token = jwt.encode({"aud": "authenticated"}, SECRET, algorithm="HS256")
    with pytest.raises(AuthError, match="subject"):
        verify_token(token, SECRET)


def test_missing_server_secret_fails_closed():
    with pytest.raises(AuthError, match="no JWT secret"):
        verify_token(make_token(), "")


def test_consent_store():
    store = InMemoryConsentStore({("a", "ai_processing")})
    assert store.has_consent("a", "ai_processing")
    assert not store.has_consent("a", "analytics")
    assert not store.has_consent("b", "ai_processing")
    assert not InMemoryConsentStore().has_consent("a", "ai_processing")


def test_staff_store():
    assert InMemoryStaffStore({"s"}).is_staff("s")
    assert not InMemoryStaffStore().is_staff("s")


def test_daily_limiter_blocks_after_limit_and_resets_next_day():
    lim = DailyLimiter(2)
    today = date(2026, 12, 5)
    assert lim.allow("u", today) and lim.allow("u", today)
    assert not lim.allow("u", today)
    assert lim.allow("other", today)
    assert lim.allow("u", today + timedelta(days=1))

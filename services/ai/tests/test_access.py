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


def test_jwks_mode_verifies_asymmetric_token(monkeypatch):
    """ES256 token signed with a throwaway key, verified through a stubbed JWKS client."""
    import time

    import jwt
    from cryptography.hazmat.primitives.asymmetric import ec

    from app.services import access

    private = ec.generate_private_key(ec.SECP256R1())
    token = jwt.encode(
        {"sub": "u9", "aud": "authenticated", "exp": int(time.time()) + 60},
        private,
        algorithm="ES256",
    )

    class Stub:
        def get_signing_key_from_jwt(self, t):
            return type("K", (), {"key": private.public_key()})()

    monkeypatch.setattr(access, "_jwks_client", lambda url: Stub())
    assert access.verify_token(token, jwks_url="https://x.test/jwks").id == "u9"
    # an HS256 token must not be accepted in JWKS mode
    hs = make_token("u9")
    with pytest.raises(AuthError):
        access.verify_token(hs, jwks_url="https://x.test/jwks")

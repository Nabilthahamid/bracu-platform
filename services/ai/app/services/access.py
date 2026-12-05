"""Login check (JWT), consent check, daily limit, staff check."""

from datetime import date
from typing import Protocol

import jwt

from app.schemas.models import User


class AuthError(Exception):
    """Missing, invalid or expired token."""


def verify_token(token: str, secret: str) -> User:
    if not secret:
        raise AuthError("server has no JWT secret configured")
    try:
        claims = jwt.decode(token, secret, algorithms=["HS256"], audience="authenticated")
    except jwt.PyJWTError as exc:
        raise AuthError("invalid token") from exc
    sub = claims.get("sub")
    if not sub:
        raise AuthError("token has no subject")
    return User(id=str(sub), role=claims.get("role", "authenticated"))


class ConsentStore(Protocol):
    def has_consent(self, user_id: str, purpose: str) -> bool: ...


class StaffStore(Protocol):
    def is_staff(self, user_id: str) -> bool: ...


class InMemoryConsentStore:
    """Test double. A Postgres version is added once the DBML defines `consents`."""

    def __init__(self, granted: set[tuple[str, str]] | None = None) -> None:
        self._granted = granted or set()

    def has_consent(self, user_id: str, purpose: str) -> bool:
        return (user_id, purpose) in self._granted


class InMemoryStaffStore:
    def __init__(self, staff: set[str] | None = None) -> None:
        self._staff = staff or set()

    def is_staff(self, user_id: str) -> bool:
        return user_id in self._staff


class DailyLimiter:
    def __init__(self, limit: int) -> None:
        self._limit = limit
        self._counts: dict[tuple[str, date], int] = {}

    def allow(self, user_id: str, today: date | None = None) -> bool:
        """Count one call and return True if still within the daily limit."""
        key = (user_id, today or date.today())
        used = self._counts.get(key, 0)
        if used >= self._limit:
            return False
        self._counts[key] = used + 1
        return True

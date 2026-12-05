"""Login check (JWT), consent check, daily limit, staff check."""

from datetime import date
from typing import Protocol

import jwt
import psycopg

from app.schemas.models import User


class AuthError(Exception):
    """Missing, invalid or expired token."""


_jwks_clients: dict[str, jwt.PyJWKClient] = {}


def _jwks_client(url: str) -> jwt.PyJWKClient:
    if url not in _jwks_clients:
        _jwks_clients[url] = jwt.PyJWKClient(url, cache_keys=True, lifespan=600)
    return _jwks_clients[url]


def verify_token(token: str, secret: str = "", jwks_url: str = "") -> User:
    """Verify a Supabase access token.

    Current Supabase projects sign with asymmetric keys (ES256/RS256): give `jwks_url`.
    Older projects use a shared HS256 secret: give `secret`. If neither is set, fail closed.
    """
    if not secret and not jwks_url:
        raise AuthError("server has no JWT secret configured")
    try:
        if jwks_url:
            key = _jwks_client(jwks_url).get_signing_key_from_jwt(token).key
            algorithms = ["ES256", "RS256"]
        else:
            key, algorithms = secret, ["HS256"]
        claims = jwt.decode(token, key, algorithms=algorithms, audience="authenticated")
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


class PgConsentStore:
    """Reads the append-only consents ledger. The newest row for a purpose wins, so a
    withdrawal (a newer row with granted = false) takes effect at once."""

    def __init__(self, database_url: str) -> None:
        self._url = database_url

    def has_consent(self, user_id: str, purpose: str) -> bool:
        with psycopg.connect(self._url) as conn, conn.cursor() as cur:
            cur.execute(
                "select granted, revoked_at from public.consents "
                "where user_id = %s and purpose = %s order by granted_at desc, id desc limit 1",
                (user_id, purpose),
            )
            row = cur.fetchone()
        return bool(row and row[0] and row[1] is None)


class PgStaffStore:
    def __init__(self, database_url: str) -> None:
        self._url = database_url

    def is_staff(self, user_id: str) -> bool:
        with psycopg.connect(self._url) as conn, conn.cursor() as cur:
            cur.execute(
                "select exists (select 1 from public.user_roles ur "
                "join public.roles r on r.id = ur.role_id "
                "join public.users u on u.id = ur.user_id "
                "where ur.user_id = %s and r.code in ('ocsar_staff', 'admin') "
                "and u.status = 'active' and u.deleted_at is null)",
                (user_id,),
            )
            return bool(cur.fetchone()[0])

"""Shared request dependencies: login check."""

from typing import Annotated

from fastapi import Depends, HTTPException, Request
from fastapi.security import HTTPAuthorizationCredentials, HTTPBearer

from app.schemas.models import User
from app.services.access import AuthError, verify_token

_bearer = HTTPBearer(auto_error=False)


def current_user(
    request: Request,
    creds: Annotated[HTTPAuthorizationCredentials | None, Depends(_bearer)],
) -> User:
    if creds is None:
        raise HTTPException(status_code=401, detail="login required")
    try:
        cfg = request.app.state.deps.settings
        return verify_token(creds.credentials, cfg.supabase_jwt_secret, cfg.supabase_jwks_url)
    except AuthError as exc:
        raise HTTPException(status_code=401, detail=str(exc)) from exc


CurrentUser = Annotated[User, Depends(current_user)]

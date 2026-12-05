"""Settings, read from the environment only. Nothing secret is ever written in code or in git."""

from __future__ import annotations

import os
from dataclasses import dataclass


@dataclass(frozen=True)
class Settings:
    database_url: str
    smtp_host: str = "127.0.0.1"
    smtp_port: int = 54325
    smtp_user: str | None = None
    smtp_password: str | None = None
    smtp_starttls: bool = False
    mail_from: str = "BRACU Platform <no-reply@bracu-platform.test>"
    app_base_url: str = "http://127.0.0.1:8080"
    poll_seconds: float = 30.0
    batch_size: int = 20

    @staticmethod
    def from_env(env: dict[str, str] | None = None) -> Settings:
        e = os.environ if env is None else env
        url = e.get("DATABASE_URL", "").strip()
        if not url:
            raise RuntimeError("DATABASE_URL is required")
        return Settings(
            database_url=url,
            smtp_host=e.get("SMTP_HOST", "127.0.0.1"),
            smtp_port=int(e.get("SMTP_PORT", "54325")),
            smtp_user=e.get("SMTP_USER") or None,
            smtp_password=e.get("SMTP_PASSWORD") or None,
            smtp_starttls=e.get("SMTP_STARTTLS", "").lower() in ("1", "true", "yes"),
            mail_from=e.get("MAIL_FROM", "BRACU Platform <no-reply@bracu-platform.test>"),
            app_base_url=e.get("APP_BASE_URL", "http://127.0.0.1:8080").rstrip("/"),
            poll_seconds=float(e.get("MAIL_POLL_SECONDS", "30")),
            batch_size=int(e.get("MAIL_BATCH_SIZE", "20")),
        )

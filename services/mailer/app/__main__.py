"""python -m app: run the worker until stopped. Settings come from the environment."""

import logging

from .config import Settings
from .queue import PgQueue
from .sender import SmtpSender
from .worker import run_forever

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(name)s %(message)s")
settings = Settings.from_env()
run_forever(
    PgQueue(settings.database_url),
    SmtpSender(settings),
    settings.app_base_url,
    settings.poll_seconds,
    settings.batch_size,
)

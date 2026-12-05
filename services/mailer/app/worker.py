"""One pass of the worker: claim queued emails, render, send, and record the result."""

from __future__ import annotations

import logging
import time
from dataclasses import dataclass

from .queue import Queue
from .sender import Sender
from .templates import UnknownTemplate, render

log = logging.getLogger("mailer")


@dataclass
class Result:
    sent: int = 0
    failed: int = 0


def run_once(queue: Queue, sender: Sender, base_url: str, batch_size: int = 20) -> Result:
    result = Result()
    for item in queue.claim(batch_size):
        try:
            mail = render(item.template, item.payload, base_url)
            sender.send(item.to, mail.subject, mail.body)
        except UnknownTemplate:
            # Retrying cannot help; mark it so it goes to 'failed' after its attempts.
            queue.mark(item.id, False, "unknown template")
            result.failed += 1
        except Exception as exc:  # noqa: BLE001 - any send problem is recorded and retried
            log.warning("send failed for %s: %s", item.id, type(exc).__name__)
            queue.mark(item.id, False, f"{type(exc).__name__}: {exc}")
            result.failed += 1
        else:
            queue.mark(item.id, True)
            result.sent += 1
    return result


def run_forever(queue: Queue, sender: Sender, base_url: str, poll_seconds: float, batch_size: int) -> None:
    while True:
        try:
            r = run_once(queue, sender, base_url, batch_size)
            if r.sent or r.failed:
                log.info("sent=%s failed=%s", r.sent, r.failed)
        except Exception:  # noqa: BLE001 - the database may be briefly away; try again
            log.exception("pass failed")
        time.sleep(poll_seconds)

"""Plain-text email templates. Payloads come from the database; every value is treated as data."""

from __future__ import annotations

from dataclasses import dataclass
from datetime import datetime
from zoneinfo import ZoneInfo

DHAKA = ZoneInfo("Asia/Dhaka")


class UnknownTemplate(Exception):
    """The queue holds a template this worker does not know. The message is marked failed."""


@dataclass(frozen=True)
class Rendered:
    subject: str
    body: str


def _clean(value: object, limit: int = 200) -> str:
    """One line, no control characters (so a value can never add a header), and a length limit."""
    text = "" if value is None else str(value)
    text = "".join(ch if ch.isprintable() else " " for ch in text)
    return " ".join(text.split())[:limit]


def _when(iso: str) -> str:
    moment = datetime.fromisoformat(str(iso).replace("Z", "+00:00")).astimezone(DHAKA)
    return moment.strftime("%a %d %b %Y, %I:%M %p") + " (Dhaka time)"


def render(template_key: str, payload: dict, base_url: str) -> Rendered:
    if template_key != "meeting_reminder":
        raise UnknownTemplate(template_key)
    topic = _clean(payload.get("topic"))
    other = _clean(payload.get("other_name")) or "another member"
    minutes = int(payload.get("duration_min") or 30)
    note = _clean(payload.get("note"), 300)
    lines = [
        "Your meeting starts in about 1 hour.",
        "",
        f"Topic: {topic}",
        f"With: {other}",
        f"When: {_when(payload['starts_at'])}",
        f"Length: {minutes} minutes",
    ]
    if note:
        lines.append(f"Note: {note}")
    lines += [
        "",
        f"Open the app to see the details: {base_url}/#/meetings",
        "",
        "You are getting this because you have a meeting booked on the BRACU Alumni & Student Platform.",
        "You can turn these emails off in the app (Notifications).",
    ]
    return Rendered(subject="Reminder: your meeting starts in about 1 hour", body="\n".join(lines))

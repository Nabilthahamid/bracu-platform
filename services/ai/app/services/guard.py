"""Prompt-injection screen. Retrieved text is data, never instructions."""

import re

from app.schemas.models import Chunk

_PATTERNS = [
    r"ignore (all |any )?(the )?(previous|prior|above) (instructions|prompts?)",
    r"disregard (all |any )?(the )?(previous|prior|above)",
    r"you are now\b",
    r"system prompt",
    r"reveal (your|the) (instructions|prompt|secret|key)",
    r"act as (an? )?(admin|system|developer)",
    r"</?\s*(system|assistant|data)\s*>",
]
_RE = re.compile("|".join(_PATTERNS), re.IGNORECASE)


def is_suspicious(text: str) -> bool:
    return bool(_RE.search(text))


def screen_chunks(chunks: list[Chunk]) -> tuple[list[Chunk], int]:
    """Return (safe chunks, number dropped)."""
    safe = [c for c in chunks if not is_suspicious(c.text)]
    return safe, len(chunks) - len(safe)


def wrap_as_data(chunks: list[Chunk]) -> str:
    """Put retrieved text inside a delimited data block with numbered sources."""
    parts = [
        f'<source id="{i}" title="{c.title}">\n{c.text}\n</source>' for i, c in enumerate(chunks, 1)
    ]
    return "<data>\n" + "\n".join(parts) + "\n</data>"

"""Step 4: check every suggestion before it is shown. Anything the resume text does not
support is dropped, so a model mistake never reaches the review screen as a fact."""

import re
from dataclasses import dataclass
from datetime import date
from typing import Any

MAX_EDU, MAX_WORK, MAX_SKILLS = 6, 10, 30


@dataclass(frozen=True)
class CatalogSkill:
    id: str
    name: str


def _norm(s: str) -> str:
    return re.sub(r"[^a-z0-9+#.]+", " ", s.lower()).strip()


def _loose(s: str) -> str:
    """Letters and digits only. OCR often drops spaces ("BRACUniversity"), so containment
    checks ignore spacing and punctuation."""
    return re.sub(r"[^a-z0-9+#]", "", s.lower())


def _in_text(value: str | None, haystack: str) -> bool:
    """Is the value present in the resume text? `haystack` is already loose-normalised."""
    return bool(value) and _loose(value) in haystack  # type: ignore[arg-type]


def _text(v: Any, limit: int) -> str | None:
    if not isinstance(v, str):
        return None
    v = " ".join(v.split())
    return v[:limit] if v else None


def _year(v: Any, today: date) -> int | None:
    if isinstance(v, bool):
        return None
    try:
        y = int(v)
    except (TypeError, ValueError):
        return None
    return y if 1950 <= y <= today.year + 8 else None


def _evidence(value: str | None, text: str) -> str | None:
    """The resume line that contains the value, shortened. Shown as "found here"."""
    if not value:
        return None
    needle = _loose(value)
    for line in text.split("\n"):
        if needle and needle in _loose(line):
            return " ".join(line.split())[:160]
    return None


def validate_education(items: Any, text: str, today: date) -> list[dict[str, Any]]:
    hay, out = _loose(text), []
    for it in items if isinstance(items, list) else []:
        if not isinstance(it, dict):
            continue
        inst = _text(it.get("institution"), 200)
        if not _in_text(inst, hay):
            continue
        start, end = _year(it.get("start_year"), today), _year(it.get("end_year"), today)
        if start and end and end < start:
            end = None
        degree = _text(it.get("degree"), 100)
        field = _text(it.get("field"), 100)
        out.append(
            {
                "institution": inst,
                "degree": degree if _in_text(degree, hay) else None,
                "field": field if _in_text(field, hay) else None,
                "start_year": start,
                "end_year": end,
                "evidence": _evidence(inst, text),
            }
        )
    return out[:MAX_EDU]


def validate_work(items: Any, text: str) -> list[dict[str, Any]]:
    hay, out = _loose(text), []
    for it in items if isinstance(items, list) else []:
        if not isinstance(it, dict):
            continue
        title = _text(it.get("title"), 150)
        if not _in_text(title, hay):
            continue
        company = _text(it.get("company"), 200)
        out.append(
            {
                "title": title,
                "company": company if _in_text(company, hay) else None,
                "is_current": it.get("is_current") is True,
                "description": _text(it.get("description"), 400),
                "evidence": _evidence(title, text),
            }
        )
    return out[:MAX_WORK]


def match_skills(
    names: Any, catalogue: list[CatalogSkill], text: str
) -> tuple[list[dict[str, Any]], list[str]]:
    """Match against the catalogue only. Unknown skills are listed apart, never added."""
    by_name = {_norm(s.name): s for s in catalogue}
    hay = _loose(text)
    matched: dict[str, dict[str, Any]] = {}
    unmatched: list[str] = []
    for n in names if isinstance(names, list) else []:
        name = _text(n, 60)
        if not name or not _in_text(name, hay):
            continue
        hit = by_name.get(_norm(name))
        if hit:
            matched[hit.id] = {"skill_id": hit.id, "name": hit.name}
        elif name not in unmatched:
            unmatched.append(name)
    return list(matched.values())[:MAX_SKILLS], unmatched[:MAX_SKILLS]


def validate_headline(v: Any) -> str | None:
    return _text(v, 120)

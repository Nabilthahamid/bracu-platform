"""Step 2: split the text under its headings, so each model call sees one small section."""

import re

_ALIASES = {
    "education": ["education", "academic background", "academics", "qualifications"],
    "experience": [
        "experience",
        "work experience",
        "professional experience",
        "employment",
        "work history",
        "internships",
        "internship",
    ],
    "skills": ["skills", "technical skills", "skills and tools", "core skills", "technologies"],
    "projects": ["projects", "academic projects", "personal projects"],
    "other": [
        "summary",
        "objective",
        "profile",
        "about me",
        "certifications",
        "awards",
        "achievements",
        "references",
        "interests",
        "languages",
        "activities",
        "publications",
    ],
}
_LOOKUP = {alias: key for key, aliases in _ALIASES.items() for alias in aliases}


def _heading(line: str) -> str | None:
    t = re.sub(r"[^a-z& ]", "", line.lower()).replace("&", "and").strip()
    t = re.sub(r"\s+", " ", t)
    if not t or len(line.strip()) > 40:
        return None
    return _LOOKUP.get(t)


def split_sections(text: str) -> dict[str, str]:
    """Returns {"header": ..., "education": ..., "experience": ..., "skills": ..., "projects": ...,
    "other": ...}. Text before the first heading is the header (name, contacts, headline)."""
    sections: dict[str, list[str]] = {"header": []}
    current = "header"
    for line in text.split("\n"):
        h = _heading(line)
        if h:
            current = h
            sections.setdefault(current, [])
            continue
        sections[current].append(line)
    return {k: "\n".join(v).strip() for k, v in sections.items() if "".join(v).strip()}

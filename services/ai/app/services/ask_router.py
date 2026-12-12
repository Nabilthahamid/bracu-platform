"""F3 Ask Router: rank alumni for a question by comparing meanings (embeddings).

The ranking only orders people the database already allowed. No chat model is used, so text in a
question or a profile cannot give instructions to anything. No names or ids are embedded.
"""

import math
import re
from typing import Any

from langchain_core.embeddings import Embeddings

TOP_N = 3
SKILL_BOOST = 0.05  # per skill named in the question
MAX_BOOST = 0.15


def question_text(data: dict[str, Any]) -> str:
    tags = ", ".join(data.get("tags") or [])
    return "\n".join(p for p in (data["title"], data.get("body") or "", tags) if p)[:3000]


def profile_text(c: dict[str, Any]) -> str:
    parts = [
        c.get("headline") or "",
        "Skills: " + ", ".join(c.get("skills") or []) if c.get("skills") else "",
        "Work: " + "; ".join(j for j in c.get("jobs") or [] if j) if c.get("jobs") else "",
        "Can help with: " + ", ".join(c.get("topics") or []) if c.get("topics") else "",
    ]
    return "\n".join(p for p in parts if p)[:1500]


def cosine(a: list[float], b: list[float]) -> float:
    dot = sum(x * y for x, y in zip(a, b, strict=True))
    norm = math.sqrt(sum(x * x for x in a)) * math.sqrt(sum(y * y for y in b))
    return dot / norm if norm else 0.0


def named_skills(text: str, skills: list[str]) -> list[str]:
    """Skills that appear in the text as whole words ("C" does not match "can")."""
    return [
        s for s in skills
        if re.search(rf"(?<![\w+#]){re.escape(s)}(?![\w+#])", text, re.IGNORECASE)
    ]


def rank(data: dict[str, Any], embeddings: Embeddings, top_n: int = TOP_N) -> list[dict[str, Any]]:
    """Best first: [{"alumni_id", "score", "reason"}]. People with an empty profile are skipped."""
    people = [(c, profile_text(c)) for c in data.get("candidates") or []]
    people = [(c, t) for c, t in people if t]
    if not people:
        return []
    question = question_text(data)
    q = embeddings.embed_query(question)
    vectors = embeddings.embed_documents([t for _, t in people])
    scored = []
    for (c, _), v in zip(people, vectors, strict=True):
        hits = named_skills(question, c.get("skills") or [])
        score = cosine(q, v) + min(len(hits) * SKILL_BOOST, MAX_BOOST)
        reason = (
            "Matches your skills: " + ", ".join(hits[:3])
            if hits
            else "Your experience looks close to this question"
        )
        scored.append(
            {
                "alumni_id": str(c["alumni_id"]),
                "score": round(min(max(score, 0.0), 1.0), 4),
                "reason": reason[:300],
            }
        )
    scored.sort(key=lambda r: r["score"], reverse=True)
    return scored[:top_n]

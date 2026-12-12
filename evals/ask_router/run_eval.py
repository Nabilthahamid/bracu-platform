"""How often is the right alumnus ranked first, and in the top 3? All data is made up.

From services/ai:  ASK_EMBEDDINGS=ollama uv run python ../../evals/ask_router/run_eval.py
"""

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "services" / "ai"))

from app.config import get_settings  # noqa: E402
from app.providers.factory import build_ask_embeddings  # noqa: E402
from app.services.ask_router import rank  # noqa: E402


def main() -> None:
    cases = json.loads((Path(__file__).parent / "cases.json").read_text(encoding="utf-8"))
    settings = get_settings()
    embeddings = build_ask_embeddings(settings)
    first = top3 = 0
    for q in cases["questions"]:
        got = [r["alumni_id"] for r in rank({"title": q["title"], "candidates": cases["alumni"]}, embeddings)]
        first += got[:1] == [q["expect"]]
        top3 += q["expect"] in got
        print(f"{'ok  ' if q['expect'] in got else 'MISS'} want {q['expect']:<9} got {', '.join(got)}  | {q['title']}")
    n = len(cases["questions"])
    print(f"\nmodel: {settings.ask_embeddings}  ranked first: {first}/{n}  in top 3: {top3}/{n}")


if __name__ == "__main__":
    main()

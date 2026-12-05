"""Test-only helpers: build small PDF and Word files in memory, and a scripted fake model."""

import io
import json
from typing import Any

from langchain_core.language_models.fake_chat_models import FakeListChatModel
from pydantic import Field

RESUME = """Fake Person
Software Engineer
fake.person@example.test | https://www.linkedin.com/in/fake-person | github.com/fakeperson

Education
BRAC University
BSc in Computer Science and Engineering, 2019 - 2023

Experience
Backend Intern, Fake Tech Ltd
2022 - 2023
Built small APIs.

Skills
Python, SQL, Rust
"""

GOOD = {
    "headline": {"headline": "Software Engineer"},
    "education": {
        "items": [
            {
                "institution": "BRAC University",
                "degree": "BSc",
                "field": "Computer Science and Engineering",
                "start_year": 2019,
                "end_year": 2023,
            }
        ]
    },
    "experience": {
        "items": [
            {
                "title": "Backend Intern",
                "company": "Fake Tech Ltd",
                "is_current": False,
                "description": "Built small APIs.",
            }
        ]
    },
    "skills": {"skills": ["Python", "SQL", "Rust"]},
}


class ScriptedLLM(FakeListChatModel):
    """Answers by section: looks at the prompt to see which section it was asked about."""

    answers: dict[str, Any] = Field(default_factory=lambda: dict(GOOD))
    prompts: list[str] = Field(default_factory=list)
    raw: str | None = None

    def _call(self, messages, stop=None, run_manager=None, **kwargs):
        text = str(messages[-1].content)
        self.prompts.append(text)
        if self.raw is not None:
            return self.raw
        for key, marker in (
            ("headline", '"headline"'),
            ("education", '"institution"'),
            ("experience", '"title"'),
            ("skills", '"skills"'),
        ):
            if marker in text.split("<resume>")[0]:
                return json.dumps(self.answers.get(key, {}))
        return "{}"


class FakeOcr:
    def __init__(self, text: str = RESUME) -> None:
        self.text = text
        self.calls = 0

    def image_to_text(self, image_bytes: bytes) -> str:
        self.calls += 1
        return self.text


def make_pdf(text: str) -> bytes:
    """A one-page PDF with the text as lines. Empty text gives a blank page (a "scan")."""

    def esc(s: str) -> str:
        return s.replace("\\", "\\\\").replace("(", "\\(").replace(")", "\\)")

    lines = [esc(line) for line in text.split("\n")] if text else []
    stream = "BT /F1 11 Tf 40 780 Td 13 TL " + " ".join(f"({ln}) Tj T*" for ln in lines) + " ET"
    objs = [
        "<< /Type /Catalog /Pages 2 0 R >>",
        "<< /Type /Pages /Kids [3 0 R] /Count 1 >>",
        (
            "<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] /Contents 4 0 R "
            "/Resources << /Font << /F1 5 0 R >> >> >>"
        ),
        f"<< /Length {len(stream)} >>\nstream\n{stream}\nendstream",
        "<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>",
    ]
    out, offsets = bytearray(b"%PDF-1.4\n"), []
    for i, body in enumerate(objs, 1):
        offsets.append(len(out))
        out += f"{i} 0 obj\n{body}\nendobj\n".encode()
    xref = len(out)
    out += f"xref\n0 {len(objs) + 1}\n0000000000 65535 f \n".encode()
    for off in offsets:
        out += f"{off:010d} 00000 n \n".encode()
    out += f"trailer\n<< /Size {len(objs) + 1} /Root 1 0 R >>\nstartxref\n{xref}\n%%EOF".encode()
    return bytes(out)


def make_docx(text: str) -> bytes:
    import docx

    d = docx.Document()
    for line in text.split("\n"):
        d.add_paragraph(line)
    buf = io.BytesIO()
    d.save(buf)
    return buf.getvalue()

"""The whole pipeline: file bytes in, validated suggestions out. Nothing is stored here, and
the raw text is dropped when the function returns."""

from datetime import date
from typing import Any

from langchain_core.language_models import BaseChatModel

from app.services.resume.extract import extract_text
from app.services.resume.fields import extract_all, find_links
from app.services.resume.ocr import OcrProvider
from app.services.resume.sections import split_sections
from app.services.resume.validate import (
    CatalogSkill,
    match_skills,
    validate_education,
    validate_headline,
    validate_work,
)


def parse_resume(
    data: bytes,
    mime: str,
    *,
    ocr: OcrProvider,
    llm: BaseChatModel,
    catalogue: list[CatalogSkill],
    today: date | None = None,
) -> dict[str, Any]:
    today = today or date.today()
    text = extract_text(data, mime, ocr)
    sections = split_sections(text)

    raw = extract_all(llm, sections, text)
    headline = validate_headline(raw.get("headline"))
    links = find_links(text)

    matched, unmatched = match_skills(raw.get("skills"), catalogue, text)
    return {
        "version": 1,
        "headline": headline,
        "links": links,
        "education": validate_education(raw.get("education"), text, today),
        "work": validate_work(raw.get("experience"), text),
        "skills": matched,
        "unmatched_skills": unmatched,
    }

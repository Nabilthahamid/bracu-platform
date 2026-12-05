"""The whole pipeline: file bytes in, validated suggestions out. Nothing is stored here, and
the raw text is dropped when the function returns."""

from datetime import date
from typing import Any

from langchain_core.language_models import BaseChatModel

from app.services.resume.extract import extract_text
from app.services.resume.fields import extract_section, find_links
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
    header = sections.get("header", "")

    headline = validate_headline(extract_section(llm, "header", header).get("headline"))
    links = find_links(text)

    edu_raw = extract_section(llm, "education", sections.get("education", ""))
    work_raw = extract_section(llm, "experience", sections.get("experience", ""))
    skills_raw = extract_section(llm, "skills", sections.get("skills", ""))

    matched, unmatched = match_skills(skills_raw.get("skills"), catalogue, text)
    return {
        "version": 1,
        "headline": headline,
        "links": links,
        "education": validate_education(edu_raw.get("items"), text, today),
        "work": validate_work(work_raw.get("items"), text),
        "skills": matched,
        "unmatched_skills": unmatched,
    }

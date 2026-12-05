"""Step 1: get text out of the file. Text layers are read directly (no OCR errors); OCR runs
only for scans and photos."""

import io

from app.services.resume.errors import ResumeError
from app.services.resume.ocr import OcrProvider

PDF = "application/pdf"
DOCX = "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
IMAGES = {"image/png", "image/jpeg"}
MAX_BYTES = 10 * 1024 * 1024
MAX_PAGES = 5
MAX_CHARS = 30_000
MIN_TEXT_CHARS = 80  # fewer than this per document: treat as a scan and use OCR


def _pdf_text(data: bytes, ocr: OcrProvider) -> str:
    import pdfplumber

    try:
        pdf = pdfplumber.open(io.BytesIO(data))
    except Exception as exc:
        raise ResumeError("unreadable_file") from exc
    with pdf:
        pages = pdf.pages[:MAX_PAGES]
        text = "\n".join((p.extract_text() or "") for p in pages)
        if len(text.strip()) >= MIN_TEXT_CHARS:
            return text
        out: list[str] = []
        for p in pages:  # a scan: render each page and read it with OCR
            buf = io.BytesIO()
            p.to_image(resolution=200).original.save(buf, format="PNG")
            out.append(ocr.image_to_text(buf.getvalue()))
        return "\n".join(out)


def _docx_text(data: bytes) -> str:
    import docx

    try:
        document = docx.Document(io.BytesIO(data))
    except Exception as exc:
        raise ResumeError("unreadable_file") from exc
    parts = [p.text for p in document.paragraphs]
    for table in document.tables:
        for row in table.rows:
            parts.append(" ".join(c.text for c in row.cells))
    return "\n".join(parts)


def extract_text(data: bytes, mime: str, ocr: OcrProvider) -> str:
    if len(data) > MAX_BYTES:
        raise ResumeError("file_too_large")
    if mime == PDF:
        text = _pdf_text(data, ocr)
    elif mime == DOCX:
        text = _docx_text(data)
    elif mime in IMAGES:
        text = ocr.image_to_text(data)
    else:
        raise ResumeError("unsupported_type")
    text = text.replace("\r\n", "\n").replace("\x00", "")
    if len(text.strip()) < 20:
        raise ResumeError("no_text_found")
    return text[:MAX_CHARS]

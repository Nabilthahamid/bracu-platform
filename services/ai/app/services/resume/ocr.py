"""OCR providers. OCR is only the fallback for scans and photos; text PDFs and Word files
are read directly. The real engine runs locally, so the image never leaves the machine."""

from typing import Protocol

from app.services.resume.errors import ResumeError


class OcrProvider(Protocol):
    def image_to_text(self, image_bytes: bytes) -> str: ...


class NoOcr:
    """Used when no OCR engine is installed: scans fail with a clear code."""

    def image_to_text(self, image_bytes: bytes) -> str:
        raise ResumeError("ocr_unavailable")


def group_lines(boxes: list[tuple[float, float, str]]) -> str:
    """Join OCR fragments (x, y, text) into reading order: top to bottom, left to right.
    Fragments whose y differ by less than a line height share a line."""
    if not boxes:
        return ""
    ordered = sorted(boxes, key=lambda b: (b[1], b[0]))
    lines: list[list[tuple[float, float, str]]] = [[ordered[0]]]
    for b in ordered[1:]:
        if abs(b[1] - lines[-1][-1][1]) <= 12:
            lines[-1].append(b)
        else:
            lines.append([b])
    return "\n".join(" ".join(t for _, _, t in sorted(line)) for line in lines)


class RapidOcrProvider:
    """Local OCR with RapidOCR (ONNX). Install with `uv sync --extra ocr`."""

    def __init__(self) -> None:
        try:
            from rapidocr_onnxruntime import RapidOCR
        except ImportError as exc:
            raise ResumeError("ocr_unavailable") from exc
        self._engine = RapidOCR()

    def image_to_text(self, image_bytes: bytes) -> str:
        result, _ = self._engine(image_bytes)
        boxes = [(float(r[0][0][0]), float(r[0][0][1]), str(r[1])) for r in (result or [])]
        return group_lines(boxes)


def build_ocr() -> OcrProvider:
    try:
        return RapidOcrProvider()
    except ResumeError:
        return NoOcr()

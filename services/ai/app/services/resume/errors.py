"""Typed failures. The code is stored on the suggestion; it never contains resume text."""


class ResumeError(Exception):
    def __init__(self, code: str) -> None:
        super().__init__(code)
        self.code = code

"""Sends one email over SMTP. The SMTP class is passed in, so tests never touch the network."""

from __future__ import annotations

import smtplib
from email.message import EmailMessage
from typing import Protocol

from .config import Settings


class Sender(Protocol):
    def send(self, to: str, subject: str, body: str) -> None: ...


class SmtpSender:
    def __init__(self, settings: Settings, smtp_factory=smtplib.SMTP) -> None:
        self._s = settings
        self._factory = smtp_factory

    def build(self, to: str, subject: str, body: str) -> EmailMessage:
        msg = EmailMessage()
        msg["From"] = self._s.mail_from
        msg["To"] = to
        msg["Subject"] = subject
        msg.set_content(body)
        return msg

    def send(self, to: str, subject: str, body: str) -> None:
        msg = self.build(to, subject, body)
        with self._factory(self._s.smtp_host, self._s.smtp_port, timeout=20) as smtp:
            if self._s.smtp_starttls:
                smtp.starttls()
            if self._s.smtp_user:
                smtp.login(self._s.smtp_user, self._s.smtp_password or "")
            smtp.send_message(msg)

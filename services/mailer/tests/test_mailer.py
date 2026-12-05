import pytest

from app.config import Settings
from app.queue import Outbound
from app.sender import SmtpSender
from app.templates import UnknownTemplate, render
from app.worker import run_once

PAYLOAD = {
    "topic": "Mock interview for backend roles",
    "other_name": "Fake Alumna",
    "starts_at": "2026-12-08T11:00:00+00:00",  # 17:00 in Dhaka
    "duration_min": 45,
    "note": "Google Meet link will follow",
}


class FakeQueue:
    def __init__(self, items):
        self.items = items
        self.marks = []

    def claim(self, limit):
        out, self.items = self.items[:limit], self.items[limit:]
        return out

    def mark(self, message_id, ok, error=None):
        self.marks.append((message_id, ok, error))


class FakeSender:
    def __init__(self, fail_on=None):
        self.sent = []
        self.fail_on = fail_on

    def send(self, to, subject, body):
        if to == self.fail_on:
            raise ConnectionRefusedError("smtp down")
        self.sent.append((to, subject, body))


def item(i="m1", to="student@example.test", template="meeting_reminder", payload=None):
    return Outbound(i, to, template, PAYLOAD if payload is None else payload)


def test_settings_need_a_database_url_and_read_the_rest():
    with pytest.raises(RuntimeError):
        Settings.from_env({})
    s = Settings.from_env({"DATABASE_URL": "postgresql://x", "SMTP_PORT": "2525", "SMTP_STARTTLS": "true",
                           "APP_BASE_URL": "https://app.example.test/"})
    assert s.smtp_port == 2525 and s.smtp_starttls and s.app_base_url == "https://app.example.test"


def test_the_reminder_shows_dhaka_time_and_the_details():
    mail = render("meeting_reminder", PAYLOAD, "http://app.test")
    assert mail.subject == "Reminder: your meeting starts in about 1 hour"
    assert "05:00 PM (Dhaka time)" in mail.body
    assert "Topic: Mock interview for backend roles" in mail.body
    assert "With: Fake Alumna" in mail.body
    assert "Length: 45 minutes" in mail.body
    assert "http://app.test/#/meetings" in mail.body


def test_a_value_can_never_add_a_header_or_a_line():
    evil = {**PAYLOAD, "topic": "Hi\r\nBcc: attacker@example.test", "other_name": "A\nB"}
    mail = render("meeting_reminder", evil, "http://app.test")
    assert "\r" not in mail.subject and "\n" not in mail.subject
    assert "Topic: Hi Bcc: attacker@example.test" in mail.body  # one line, so it is not a header


def test_an_unknown_template_is_refused():
    with pytest.raises(UnknownTemplate):
        render("newsletter", {}, "http://app.test")


def test_the_worker_sends_and_marks_each_message():
    q, s = FakeQueue([item("a"), item("b", to="alumna@example.test")]), FakeSender()
    r = run_once(q, s, "http://app.test")
    assert (r.sent, r.failed) == (2, 0)
    assert [m[:2] for m in q.marks] == [("a", True), ("b", True)]
    assert [x[0] for x in s.sent] == ["student@example.test", "alumna@example.test"]


def test_a_failed_send_is_recorded_and_does_not_stop_the_rest():
    q, s = FakeQueue([item("a", to="bad@example.test"), item("b")]), FakeSender(fail_on="bad@example.test")
    r = run_once(q, s, "http://app.test")
    assert (r.sent, r.failed) == (1, 1)
    assert q.marks[0][0] == "a" and q.marks[0][1] is False and "ConnectionRefusedError" in q.marks[0][2]
    assert q.marks[1][:2] == ("b", True)


def test_an_unknown_template_is_marked_failed_without_sending():
    q, s = FakeQueue([item("a", template="newsletter")]), FakeSender()
    r = run_once(q, s, "http://app.test")
    assert (r.sent, r.failed) == (0, 1) and s.sent == []
    assert q.marks == [("a", False, "unknown template")]


def test_an_empty_queue_does_nothing():
    r = run_once(FakeQueue([]), FakeSender(), "http://app.test")
    assert (r.sent, r.failed) == (0, 0)


class FakeSmtp:
    log = []

    def __init__(self, host, port, timeout=None):
        FakeSmtp.log.append(("connect", host, port))

    def __enter__(self):
        return self

    def __exit__(self, *a):
        return False

    def starttls(self):
        FakeSmtp.log.append(("starttls",))

    def login(self, u, p):
        FakeSmtp.log.append(("login", u))

    def send_message(self, msg):
        FakeSmtp.log.append(("send", msg["To"], msg["Subject"]))


def test_the_smtp_sender_connects_logs_in_and_sends():
    FakeSmtp.log = []
    s = Settings(database_url="x", smtp_host="smtp.example.test", smtp_port=587, smtp_user="u",
                 smtp_password="p", smtp_starttls=True)
    SmtpSender(s, smtp_factory=FakeSmtp).send("a@example.test", "Hi", "Body")
    assert FakeSmtp.log == [("connect", "smtp.example.test", 587), ("starttls",), ("login", "u"),
                            ("send", "a@example.test", "Hi")]


def test_the_message_has_the_right_headers():
    s = Settings(database_url="x", mail_from="BRACU <no-reply@example.test>")
    m = SmtpSender(s).build("a@example.test", "Subject", "Body")
    assert m["From"] == "BRACU <no-reply@example.test>" and m["To"] == "a@example.test"

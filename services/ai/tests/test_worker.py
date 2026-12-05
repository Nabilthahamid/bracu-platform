import httpx
import pytest

from app.workers.jobs import SupabaseAdmin, make_handlers, run_once


class FakeQueue:
    def __init__(self, jobs):
        self.jobs, self.done, self.failed, self.asked = list(jobs), [], [], None

    def claim(self, types):
        self.asked = types
        return self.jobs.pop(0) if self.jobs else None

    def complete(self, job_id):
        self.done.append(job_id)

    def fail(self, job_id, error):
        self.failed.append((job_id, error))


def test_empty_queue_returns_false():
    assert run_once(FakeQueue([]), {"x": lambda p: None}) is False


def test_success_completes_and_only_asks_for_known_types():
    seen = []
    q = FakeQueue([{"id": "j1", "type": "x", "payload": {"a": 1}}])
    assert run_once(q, {"x": seen.append}) is True
    assert seen == [{"a": 1}] and q.done == ["j1"] and q.asked == ["x"]


def test_handler_error_marks_failed_and_does_not_crash():
    def boom(_):
        raise RuntimeError("nope")

    q = FakeQueue([{"id": "j2", "type": "x", "payload": None}])
    assert run_once(q, {"x": boom}) is True
    assert q.done == [] and q.failed == [("j2", "RuntimeError: nope")]


def make_admin(calls, status=204):
    def handler(request: httpx.Request) -> httpx.Response:
        calls.append((request.method, request.url.path, request.read()))
        return httpx.Response(status)

    return SupabaseAdmin(
        "http://x.test/", "service-key-fake", httpx.Client(transport=httpx.MockTransport(handler))
    )


def test_delete_auth_user_calls_admin_api_with_service_key():
    calls = []
    handlers = make_handlers(make_admin(calls))
    handlers["delete_auth_user"]({"user_id": "u-1"})
    assert calls == [("DELETE", "/auth/v1/admin/users/u-1", b"")]


def test_delete_auth_user_treats_404_as_done():
    handlers = make_handlers(make_admin([], status=404))
    handlers["delete_auth_user"]({"user_id": "gone"})


def test_delete_storage_objects_groups_by_bucket():
    calls = []
    handlers = make_handlers(make_admin(calls, 200))
    handlers["delete_storage_objects"](
        {
            "objects": [
                {"bucket": "user-files", "key": "u/a.pdf"},
                {"bucket": "user-files", "key": "u/b.png"},
            ]
        }
    )
    assert len(calls) == 1 and calls[0][1] == "/storage/v1/object/user-files"
    assert b"u/a.pdf" in calls[0][2] and b"u/b.png" in calls[0][2]


def test_delete_storage_objects_with_nothing_makes_no_call():
    calls = []
    make_handlers(make_admin(calls))["delete_storage_objects"]({"objects": []})
    assert calls == []


def test_server_error_raises_so_the_job_is_retried():
    with pytest.raises(httpx.HTTPStatusError):
        make_handlers(make_admin([], status=500))["delete_auth_user"]({"user_id": "u"})

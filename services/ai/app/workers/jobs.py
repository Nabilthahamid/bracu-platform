"""Background job worker. Claims rows from public.jobs (FOR UPDATE SKIP LOCKED) using the
service connection, runs a handler, then marks the job done or failed (retried up to 3 times)."""

from collections.abc import Callable
from typing import Any, Protocol

import httpx
import psycopg
from psycopg.rows import dict_row


class JobQueue(Protocol):
    def claim(self, types: list[str] | None) -> dict[str, Any] | None: ...
    def complete(self, job_id: str) -> None: ...
    def fail(self, job_id: str, error: str) -> None: ...


class PgJobQueue:
    def __init__(self, database_url: str) -> None:
        self._url = database_url

    def claim(self, types: list[str] | None) -> dict[str, Any] | None:
        with psycopg.connect(self._url, row_factory=dict_row) as conn:
            row = conn.execute("select * from public.claim_job(%s)", (types,)).fetchone()
        return row if row and row.get("id") else None

    def complete(self, job_id: str) -> None:
        with psycopg.connect(self._url) as conn:
            conn.execute("select public.complete_job(%s)", (job_id,))

    def fail(self, job_id: str, error: str) -> None:
        with psycopg.connect(self._url) as conn:
            conn.execute("select public.fail_job(%s, %s)", (job_id, error))


class SupabaseAdmin:
    """Calls the Supabase Auth and Storage admin APIs. Uses the service-role key, so it
    runs only here on the server, never in the app."""

    def __init__(self, url: str, service_key: str, client: httpx.Client | None = None) -> None:
        self._url = url.rstrip("/")
        self._client = client or httpx.Client(timeout=15)
        self._headers = {"apikey": service_key, "Authorization": f"Bearer {service_key}"}

    def delete_user(self, user_id: str) -> None:
        r = self._client.delete(f"{self._url}/auth/v1/admin/users/{user_id}", headers=self._headers)
        if r.status_code not in (200, 204, 404):  # 404: already gone
            r.raise_for_status()

    def remove_objects(self, bucket: str, keys: list[str]) -> None:
        if not keys:
            return
        r = self._client.request(
            "DELETE",
            f"{self._url}/storage/v1/object/{bucket}",
            headers=self._headers,
            json={"prefixes": keys},
        )
        r.raise_for_status()

    def download_object(self, bucket: str, key: str) -> bytes:
        r = self._client.get(f"{self._url}/storage/v1/object/{bucket}/{key}", headers=self._headers)
        r.raise_for_status()
        return r.content


Handler = Callable[[dict[str, Any]], None]


def make_handlers(admin: SupabaseAdmin) -> dict[str, Handler]:
    def delete_storage_objects(payload: dict[str, Any]) -> None:
        by_bucket: dict[str, list[str]] = {}
        for obj in payload.get("objects", []):
            by_bucket.setdefault(obj["bucket"], []).append(obj["key"])
        for bucket, keys in by_bucket.items():
            admin.remove_objects(bucket, keys)

    def delete_auth_user(payload: dict[str, Any]) -> None:
        admin.delete_user(payload["user_id"])

    return {"delete_storage_objects": delete_storage_objects, "delete_auth_user": delete_auth_user}


def run_once(queue: JobQueue, handlers: dict[str, Handler]) -> bool:
    """Process at most one job. Returns True if a job was claimed."""
    job = queue.claim(list(handlers))
    if job is None:
        return False
    try:
        handlers[job["type"]](job.get("payload") or {})
    except Exception as exc:  # noqa: BLE001 - deliberate: any handler error means retry or fail
        queue.fail(str(job["id"]), f"{type(exc).__name__}: {exc}")
    else:
        queue.complete(str(job["id"]))
    return True

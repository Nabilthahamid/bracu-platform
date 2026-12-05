"""Needs local Supabase. RUN_INTEGRATION=1 uv run pytest -m integration --no-cov"""

import os

import psycopg
import pytest

from app.workers.jobs import PgJobQueue, run_once

pytestmark = [
    pytest.mark.integration,
    pytest.mark.skipif(os.getenv("RUN_INTEGRATION") != "1", reason="set RUN_INTEGRATION=1"),
]
DB = os.getenv("DATABASE_URL", "postgresql://postgres:postgres@127.0.0.1:54322/postgres")


def test_queue_roundtrip_retries_then_fails():
    with psycopg.connect(DB, autocommit=True) as c:
        c.execute("delete from public.jobs where type = 'it_job'")
        c.execute("select public.enqueue_job('it_job', '{\"n\":1}')")
    q = PgJobQueue(DB)
    seen = []
    assert run_once(q, {"it_job": seen.append}) is True and seen == [{"n": 1}]
    assert run_once(q, {"it_job": seen.append}) is False  # done, nothing left

    def boom(_):
        raise RuntimeError("x")

    with psycopg.connect(DB, autocommit=True) as c:
        c.execute("select public.enqueue_job('it_job', null)")
        for _ in range(3):  # three failed attempts mark it failed (run_at pushed forward each time)
            c.execute(
                "update public.jobs set run_at = now() where type = 'it_job' and status = 'queued'"
            )
            run_once(q, {"it_job": boom})
        status = c.execute(
            "select status::text from public.jobs where type = 'it_job' order by created_at desc limit 1"
        ).fetchone()[0]
        c.execute("delete from public.jobs where type = 'it_job'")
    assert status == "failed"

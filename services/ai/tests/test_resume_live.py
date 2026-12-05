"""Live checks against the local Supabase (and, for the second test, a local Ollama model).

    supabase start && supabase db reset
    RUN_INTEGRATION=1 SUPABASE_URL=... SUPABASE_PUBLISHABLE_KEY=... \
      SUPABASE_SERVICE_ROLE_KEY=... uv run pytest -m integration --no-cov tests/test_resume_live.py

Uses the fake seed user student.one (consent already given) and a fake resume only.
"""

import os

import httpx
import psycopg
import pytest

from app.config import Settings
from app.providers.factory import build_resume_llm
from app.services.access import PgConsentStore
from app.services.resume.ocr import NoOcr
from app.workers.jobs import PgJobQueue, SupabaseAdmin, run_once
from app.workers.resume_job import PgResumeStore, make_resume_handler
from tests.resume_helpers import RESUME, ScriptedLLM, make_pdf

pytestmark = [
    pytest.mark.integration,
    pytest.mark.skipif(os.getenv("RUN_INTEGRATION") != "1", reason="set RUN_INTEGRATION=1"),
]
DB = os.getenv("DATABASE_URL", "postgresql://postgres:postgres@127.0.0.1:54322/postgres")
URL = os.getenv("SUPABASE_URL", "http://127.0.0.1:54321")
PUBLISHABLE = os.getenv("SUPABASE_PUBLISHABLE_KEY", "")
SERVICE = os.getenv("SUPABASE_SERVICE_ROLE_KEY", "")
STUDENT_ONE = "a0000000-0000-0000-0000-000000000001"


def _login() -> str:
    r = httpx.post(
        f"{URL}/auth/v1/token?grant_type=password",
        headers={"apikey": PUBLISHABLE},
        json={"email": "student.one@example.test", "password": "dev-only-password"},
    )
    r.raise_for_status()
    return r.json()["access_token"]


def _upload_and_request(token: str, name: str) -> str:
    h = {"apikey": PUBLISHABLE, "Authorization": f"Bearer {token}"}
    key = f"{STUDENT_ONE}/resume/{name}.pdf"
    up = httpx.post(
        f"{URL}/storage/v1/object/user-files/{key}",
        headers={**h, "Content-Type": "application/pdf"},
        content=make_pdf(RESUME),
    )
    up.raise_for_status()
    rpc = httpx.post(
        f"{URL}/rest/v1/rpc/request_resume_parse",
        headers=h,
        json={"p_storage_key": key, "p_mime_type": "application/pdf", "p_size_bytes": 1000},
    )
    rpc.raise_for_status()
    return rpc.json()


def _row(token: str, suggestion: str) -> dict:
    r = httpx.get(
        f"{URL}/rest/v1/profile_suggestions?id=eq.{suggestion}&select=parse_status,error_code,suggested",
        headers={"apikey": PUBLISHABLE, "Authorization": f"Bearer {token}"},
    )
    r.raise_for_status()
    return r.json()[0]


def _run_worker(llm) -> None:
    admin = SupabaseAdmin(URL, SERVICE)
    handler = make_resume_handler(
        storage=admin,
        store=PgResumeStore(DB),
        consents=PgConsentStore(DB),
        ocr=NoOcr(),
        llm=llm,
    )
    assert run_once(PgJobQueue(DB), {"resume_parse": handler}) is True


def _clean() -> None:
    if SERVICE:
        SupabaseAdmin(URL, SERVICE).remove_objects(
            "user-files",
            [f"{STUDENT_ONE}/resume/scripted.pdf", f"{STUDENT_ONE}/resume/ollama.pdf"],
        )
    with psycopg.connect(DB, autocommit=True) as c:
        c.execute(
            "delete from public.jobs where type = 'resume_parse' and payload->>'user_id' = %s",
            (STUDENT_ONE,),
        )
        c.execute("delete from public.profile_suggestions where user_id = %s", (STUDENT_ONE,))


@pytest.fixture(autouse=True)
def _need_keys():
    if not (PUBLISHABLE and SERVICE):
        pytest.skip("set SUPABASE_PUBLISHABLE_KEY and SUPABASE_SERVICE_ROLE_KEY")
    _clean()
    yield
    _clean()


def test_whole_flow_with_a_scripted_model():
    """Upload -> database function -> job -> worker -> storage download -> result row."""
    token = _login()
    sid = _upload_and_request(token, "scripted")
    assert _row(token, sid)["parse_status"] == "queued"
    _run_worker(ScriptedLLM(responses=["x"]))
    row = _row(token, sid)
    assert row["parse_status"] == "ready", row
    assert row["suggested"]["education"][0]["institution"] == "BRAC University"
    assert [s["name"] for s in row["suggested"]["skills"]] == ["Python", "SQL"]
    assert "Rust" in row["suggested"]["unmatched_skills"]


def test_whole_flow_with_the_real_local_model():
    """Same flow with Ollama doing the field extraction. Skipped if Ollama is not running."""
    s = Settings(resume_llm="ollama", ollama_model=os.getenv("OLLAMA_MODEL", "qwen2.5:7b"))
    try:
        httpx.get(f"{s.ollama_base_url}/api/version", timeout=2).raise_for_status()
    except httpx.HTTPError:
        pytest.skip("Ollama is not running")
    import time

    llm = build_resume_llm(s)
    llm.invoke("{}")  # warm-up, as the worker does at start-up
    token = _login()
    started = time.time()
    sid = _upload_and_request(token, "ollama")
    _run_worker(llm)
    row = _row(token, sid)
    print(f"REAL MODEL: request to ready in {time.time() - started:.1f}s")
    assert row["parse_status"] == "ready", row
    r = row["suggested"]
    print("REAL MODEL RESULT:", r)
    assert any("BRAC" in e["institution"] for e in r["education"])
    assert any("Backend" in w["title"] for w in r["work"])
    assert {"Python", "SQL"} <= {k["name"] for k in r["skills"]}

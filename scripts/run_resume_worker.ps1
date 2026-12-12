# Starts the resume-reading worker against the LOCAL Supabase and a LOCAL Ollama model.
# Keys are read from `supabase status` into this process only; nothing is printed or saved.
#   powershell -ExecutionPolicy Bypass -File scripts\run_resume_worker.ps1
param([string]$Model = "qwen2.5:7b")

$sb = Get-Command supabase -ErrorAction SilentlyContinue
if (-not $sb) { $sb = "C:\Users\thaha\dev\supabase-cli\supabase.exe" } else { $sb = $sb.Source }

$vars = @{}
& $sb status -o env 2>$null | ForEach-Object {
  if ($_ -match '^([A-Z_]+)="?(.*?)"?$') { $vars[$Matches[1]] = $Matches[2] }
}
if (-not $vars["SERVICE_ROLE_KEY"]) { throw "Local Supabase is not running. Run: supabase start" }

$env:RESUME_LLM = "ollama"
$env:STUDY_LLM = "ollama"
$env:DRAFTS_LLM = "ollama"
$env:ASK_EMBEDDINGS = "ollama"
$env:OLLAMA_MODEL = $Model
$env:DATABASE_URL = "postgresql://postgres:postgres@127.0.0.1:54322/postgres"
$env:SUPABASE_URL = $vars["API_URL"]
$env:SUPABASE_SERVICE_ROLE_KEY = $vars["SERVICE_ROLE_KEY"]

# Ollama must be running (the installer starts it; otherwise: ollama serve)
try { Invoke-RestMethod http://127.0.0.1:11434/api/version | Out-Null }
catch { Write-Warning "Ollama is not answering on 127.0.0.1:11434. Start it first."; }

Set-Location (Join-Path $PSScriptRoot "..\services\ai")
python -m uv run --extra ocr python -m app.workers.run

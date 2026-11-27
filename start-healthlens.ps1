$ErrorActionPreference = "Stop"
Write-Host "Starting HealthLens Clinical Report Workspace on http://127.0.0.1:8000 ..." -ForegroundColor Cyan
& "$PSScriptRoot\.venv\Scripts\uvicorn.exe" backend.main:app --host 127.0.0.1 --port 8000

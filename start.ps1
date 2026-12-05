Write-Host "Starting CAMPUS AI Backend (port 8000) and Frontend (port 5173)..." -ForegroundColor Cyan

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$backendDir = Join-Path $root "backend"
$frontendDir = Join-Path $root "frontend"
$pythonExe = Join-Path $backendDir ".venv\Scripts\python.exe"

Start-Process -FilePath $pythonExe -ArgumentList "-m", "uvicorn", "app.main:app", "--host", "127.0.0.1", "--port", "8000" -WorkingDirectory $backendDir
Start-Process -FilePath "npm.cmd" -ArgumentList "run", "dev" -WorkingDirectory $frontendDir

Write-Host "CAMPUS AI Backend: http://127.0.0.1:8000/docs" -ForegroundColor Green
Write-Host "CAMPUS AI Frontend: http://localhost:5173" -ForegroundColor Green

# Orquestador para POC-01: RVC + W-Okada
# Ejecutar desde la raíz: ./start_poc.ps1

Write-Host "--- Lanzando Ecosistema Voice Clone ---" -ForegroundColor Cyan

$venv_python = "$(Get-Location)/.venv/Scripts/python.exe"

if (!(Test-Path $venv_python)) {
    Write-Error "No se encontró el entorno virtual. Ejecuta ./install.ps1 primero."
    exit
}

# 1. Lanzar RVC WebUI (Puerto 7865)
Write-Host "🚀 Iniciando RVC WebUI (Motor de Entrenamiento)..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '01-rvc-webui'; & '$venv_python' infer-web.py --pycmd '$venv_python' --port 7865" -WindowStyle Normal

# 2. Lanzar W-Okada (Puerto 18888)
Write-Host "🎙️ Iniciando W-Okada (Cambiador en Tiempo Real)..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '02-w-okada-realtime/server'; & '$venv_python' MMVCServerSIO.py --port 18888" -WindowStyle Normal

Write-Host ""
Write-Host "--- ✅ Todo en marcha! ---" -ForegroundColor Green
Write-Host "🔹 RVC WebUI: http://localhost:7865"
Write-Host "🔹 W-Okada:   http://localhost:18888"
Write-Host ""
Write-Host "Presiona cualquier tecla para cerrar el orquestador (las ventanas se mantendrán abiertas)." -ForegroundColor Gray
Read-Host

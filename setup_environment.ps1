# Environment Setup for POC-01: RVC + W-Okada
# Usage: ./setup_environment.ps1

Write-Host "--- 🛠️  Setting up POC-01 Environment ---" -ForegroundColor Cyan

# 1. System Requirements Check
if (!(Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Error "Winget is missing. Please install App Installer from Microsoft Store."
    exit
}

Write-Host "[1/6] Installing C++ Build Tools (Required for fairseq)..." -ForegroundColor Yellow
winget install --id Microsoft.VisualStudio.2022.BuildTools --silent --override "--wait --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"

# 2. Virtual Environment Creation
Write-Host "[2/6] Creating unified virtual environment with Python 3.10..." -ForegroundColor Yellow
uv venv --python 3.10

# 3. Torch Installation with CUDA Support
Write-Host "[3/6] Installing Torch with CUDA 11.8 support..." -ForegroundColor Yellow
uv pip install torch==2.0.1 torchvision==0.15.2 torchaudio==2.0.2 --index-url https://download.pytorch.org/whl/cu118 --force-reinstall

# 4. Tools Dependencies
Write-Host "[4/6] Installing RVC and W-Okada dependencies..." -ForegroundColor Yellow
uv pip install -r 01-rvc-webui/requirements.txt
uv pip install -r 02-w-okada-realtime/server/requirements.txt

# 5. Stability Patches (Dependency Conflict Resolution)
Write-Host "[5/6] Applying compatibility patches (NumPy, Numba, Gradio)..." -ForegroundColor Yellow
uv pip install "numpy==1.23.5" "numba==0.56.4" "llvmlite==0.39.0" "setuptools<70.0.0" "gradio==3.34.0" "gradio-client==0.2.7"

# 6. Core Assets Download
Write-Host "[6/6] Downloading base models and preparing folders..." -ForegroundColor Yellow
$rvc_root = "01-rvc-webui"
$assets_path = "$rvc_root/assets"
$weights_path = "$rvc_root/weights"
$logs_path = "$rvc_root/logs"

# Crear carpetas esenciales
if (!(Test-Path "$assets_path/hubert")) { New-Item -ItemType Directory -Path "$assets_path/hubert" -Force }
if (!(Test-Path "$assets_path/rmvpe")) { New-Item -ItemType Directory -Path "$assets_path/rmvpe" -Force }
if (!(Test-Path $weights_path)) { New-Item -ItemType Directory -Path $weights_path -Force }
if (!(Test-Path $logs_path)) { New-Item -ItemType Directory -Path $logs_path -Force }

# Descargar pre-trains
curl.exe -L -o "$assets_path/hubert/hubert_base.pt" https://huggingface.co/lj1995/VoiceConversionWebUI/resolve/main/hubert_base.pt
curl.exe -L -o "$assets_path/rmvpe/rmvpe.pt" https://huggingface.co/lj1995/VoiceConversionWebUI/resolve/main/rmvpe.pt

Write-Host "--- ✅ Setup Complete! ---" -ForegroundColor Green
Write-Host "Run './start_poc.ps1' to launch the project."

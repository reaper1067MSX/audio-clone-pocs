#!/bin/bash

# Environment Setup for POC-01: RVC + W-Okada (macOS)
# Usage: chmod +x setup_environment.sh && ./setup_environment.sh

echo "--- 🛠️  Setting up POC-01 Environment (macOS) ---"

# 1. Architecture Detection
ARCH=$(uname -m)
if [ "$ARCH" == "arm64" ]; then
    echo "🚀 Architecture: Apple Silicon (Mx) detected."
    PLATFORM_MSG="Device set to 'mps' (Metal) in W-Okada."
else
    echo "💻 Architecture: Intel detected."
    PLATFORM_MSG="Device set to 'cpu' (Real-time might be slow)."
fi

# 2. Homebrew Check
if ! command -v brew &> /dev/null; then
    echo "❌ Error: Homebrew is missing. Install it at https://brew.sh/"
    exit 1
fi

echo "[1/6] Installing system dependencies via Brew..."
brew install ffmpeg pkg-config

# 3. Virtual Environment Creation
echo "[2/6] Creating unified virtual environment with Python 3.10..."
uv venv --python 3.10

# 4. Torch Installation
echo "[3/6] Installing Torch for macOS..."
uv pip install torch torchvision torchaudio

# 5. Tools Dependencies
echo "[4/6] Installing RVC and W-Okada dependencies..."
export CC=clang
export CXX=clang++
uv pip install -r 01-rvc-webui/requirements.txt
uv pip install -r 02-w-okada-realtime/server/requirements.txt

# 6. Stability Patches
echo "[5/6] Applying compatibility patches..."
uv pip install "numpy==1.23.5" "numba==0.56.4" "llvmlite==0.39.0" "setuptools<70.0.0" "gradio==3.34.0" "gradio-client==0.2.7"

# 7. Core Assets Download
echo "[6/6] Downloading base models (Hubert & RMVPE)..."
ASSETS_PATH="01-rvc-webui/assets"
mkdir -p "$ASSETS_PATH/hubert" "$ASSETS_PATH/rmvpe"

curl -L -o "$ASSETS_PATH/hubert/hubert_base.pt" https://huggingface.co/lj1995/VoiceConversionWebUI/resolve/main/hubert_base.pt
curl -L -o "$ASSETS_PATH/rmvpe/rmvpe.pt" https://huggingface.co/lj1995/VoiceConversionWebUI/resolve/main/rmvpe.pt

echo ""
echo "--- ✅ Setup Complete! ---"
echo "👉 $PLATFORM_MSG"
echo "🔹 To start: cd 01-rvc-webui && ../.venv/bin/python infer-web.py"

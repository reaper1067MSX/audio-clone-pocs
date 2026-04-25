#!/bin/bash

# Orchestrator for POC-01: RVC + W-Okada (macOS)
# Usage: chmod +x start_poc.sh && ./start_poc.sh

echo "--- 🚀 Launching Voice Clone Ecosystem (macOS) ---"

VENV_PYTHON="$(pwd)/.venv/bin/python"

if [ ! -f "$VENV_PYTHON" ]; then
    echo "❌ Error: Virtual environment not found. Run ./setup_environment.sh first."
    exit 1
fi

# 1. Launch RVC WebUI (Port 7865)
echo "📡 Starting RVC WebUI (Training Motor)..."
osascript -e "tell application \"Terminal\" to do script \"cd '$(pwd)/01-rvc-webui' && '$VENV_PYTHON' infer-web.py --pycmd '$VENV_PYTHON' --port 7865\""

# 2. Launch W-Okada (Port 18888)
echo "🎙️ Starting W-Okada (Real-time Changer)..."
osascript -e "tell application \"Terminal\" to do script \"cd '$(pwd)/02-w-okada-realtime/server' && '$VENV_PYTHON' MMVCServerSIO.py --port 18888\""

echo ""
echo "--- ✅ All systems go! ---"
echo "🔹 RVC WebUI: http://localhost:7865"
echo "🔹 W-Okada:   http://localhost:18888"
echo ""
echo "Press any key to close this orchestrator (the separate Terminal windows will stay open)."
read -n 1 -s

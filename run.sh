#!/usr/bin/env bash
# ============================================================
#  run.sh — Launch PS to EXE Converter
#  Handles venv setup and code protection automatically.
#
#  Usage:
#    chmod +x run.sh
#    ./run.sh
# ============================================================
set -e
cd "$(dirname "$0")"

VENV_DIR="./venv"

# Create venv if it doesn't exist
if [ ! -d "$VENV_DIR" ]; then
    echo "[*] Setting up virtual environment (first run only)..."
    python3 -m venv "$VENV_DIR"
fi

# Activate venv
source "$VENV_DIR/bin/activate"

# Install dependencies inside venv (no system restrictions)
echo "[*] Checking dependencies..."
pip install customtkinter Pillow --quiet --disable-pip-version-check

# ── Auto-protect source on first run ──────────────────────────────────────────
# If ps2exe_tool.py still exists, compile it to .pyc and delete the source.
# This runs automatically — no manual protect.sh needed.
if [ -f "ps2exe_tool.py" ]; then
    echo "[*] Protecting source code..."
    python3 -m py_compile ps2exe_tool.py

    PYC_SRC=$(python3 -c "
import sys, os
tag = sys.implementation.cache_tag
print(os.path.join('__pycache__', 'ps2exe_tool.' + tag + '.pyc'))
")
    if [ -f "$PYC_SRC" ]; then
        cp "$PYC_SRC" ps2exe_tool.pyc
        rm -f ps2exe_tool.py
        rm -rf __pycache__
        echo "[+] Source protected. ps2exe_tool.py has been removed."
    else
        echo "[!] Warning: Could not compile source. Running as .py"
    fi
fi
# ─────────────────────────────────────────────────────────────────────────────

# Launch the app
echo "[*] Launching PS to EXE Converter..."
if [ -f "ps2exe_tool.pyc" ]; then
    python3 ps2exe_tool.pyc
else
    echo "[!] Error: ps2exe_tool.pyc not found."
    exit 1
fi

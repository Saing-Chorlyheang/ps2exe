#!/usr/bin/env bash
# ============================================================
#  protect.sh — Compile ps2exe_tool.py to bytecode (.pyc)
#  Run this ONCE on your Kali machine to protect the code.
#  The original .py source is deleted; only the binary .pyc
#  remains, which cannot be read as plain text.
#
#  Usage:
#    chmod +x protect.sh run.sh
#    ./protect.sh
# ============================================================
set -e
cd "$(dirname "$0")"

echo ""
echo "  PS to EXE Converter - Code Protection"
echo "  Copyright (c) 2026 Chorlyheang"
echo ""

# Check python
if ! command -v python3 &>/dev/null; then
    echo "[!] python3 not found."
    exit 1
fi
echo "[*] $(python3 --version)"

# Make sure the source exists
if [ ! -f "ps2exe_tool.py" ]; then
    echo "[!] ps2exe_tool.py not found. Nothing to protect."
    exit 1
fi

# Clean any leftover pyarmor artifacts and old bytecode
rm -rf pyarmor_runtime_000000 dist __pycache__

# Compile to bytecode
echo "[*] Compiling ps2exe_tool.py to bytecode..."
python3 -m py_compile ps2exe_tool.py

# Locate the .pyc file Python wrote into __pycache__
PYC_SRC=$(python3 -c "
import importlib.util, sys, os
tag = sys.implementation.cache_tag          # e.g. cpython-313
pyc = os.path.join('__pycache__', 'ps2exe_tool.' + tag + '.pyc')
print(pyc)
")

if [ ! -f "$PYC_SRC" ]; then
    echo "[!] Compiled .pyc not found at: $PYC_SRC"
    exit 1
fi

# Copy to the tool directory as ps2exe_tool.pyc
cp "$PYC_SRC" ps2exe_tool.pyc
echo "[*] Bytecode written to: ps2exe_tool.pyc"

# Remove the readable source file
rm -f ps2exe_tool.py
rm -rf __pycache__
echo "[*] Original ps2exe_tool.py removed."

echo ""
echo "  [+] Done! The source code is now protected."
echo "  [+] ps2exe_tool.pyc is a binary file — not human-readable."
echo ""
echo "  To run the tool: ./run.sh"
echo ""

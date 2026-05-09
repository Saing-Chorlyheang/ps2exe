# PS to EXE Converter — v1.3.0

> Convert PowerShell scripts (`.ps1`) into standalone Windows executables (`.exe`) directly from Linux.

**Created by Chorlyheang** | Copyright 2026 | All Rights Reserved

---

## What is this tool?

**PS to EXE Converter** is a GUI tool that takes any PowerShell `.ps1` script and compiles it into a Windows `.exe` file. The output EXE is fully standalone — when run on a Windows machine, it automatically extracts and executes the embedded PowerShell script without requiring any extra files.

### How it works

1. You select a `.ps1` script and an output `.exe` path
2. The tool embeds the script as base64 inside a C# stub
3. The C# stub is compiled into a Windows PE executable using **Mono (mcs)**
4. The resulting `.exe` runs on any Windows machine that has PowerShell installed

---

## Features

- Modern dark-themed GUI (customtkinter)
- Cross-compiles Windows EXE directly from Linux
- Hide or show console window option
- x64 / x86 platform selector
- Require Administrator (UAC elevation) option
- Custom icon (.ico) support
- Color-coded output log (info / success / warning / error)
- Animated progress bar during conversion

---

## Requirements

| Requirement | Install command |
|---|---|
| Python 3 | Pre-installed on Kali |
| Mono C# compiler | `sudo apt install mono-mcs` |
| customtkinter | Auto-installed by `run.sh` |
| Pillow | Auto-installed by `run.sh` |

---

## How to Run

### First time setup

```bash
# 1. Install Mono (required for compiling .exe)
sudo apt install mono-mcs

# 2. Make scripts executable
chmod +x run.sh protect.sh

# 3. Launch the tool
./run.sh
```

> `run.sh` automatically creates a virtual environment and installs
> all Python dependencies on the first run. No manual pip commands needed.

### Every time after

```bash
./run.sh
```

---

## How to Use

1. **PowerShell Script (.ps1)** — Click `Browse` and select your `.ps1` file
2. **Output EXE** — Choose where to save the output `.exe`
3. **Icon (.ico)** — Optional: set a custom icon for the EXE
4. **Options:**
   - `Hide Console Window` — EXE runs silently (no black terminal popup)
   - `x64 Platform` — Compile as 64-bit (recommended)
   - `Require Administrator` — EXE will prompt for UAC elevation on Windows
5. **Method** — Use `CSC stub (Mono/mcs)` on Linux
6. Click **Convert** — the output log shows progress in real time

---

## Code Protection (Automatic)

Source code protection is **automatic** — no extra steps needed.

The first time `./run.sh` is executed, it will:
- Compile `ps2exe_tool.py` to Python bytecode (`ps2exe_tool.pyc`)
- **Delete** the original `ps2exe_tool.py` immediately
- All future launches run from the binary `.pyc` only

The `.pyc` file is not human-readable. Anyone who receives this tool
will have the source protected the moment they run it.

> `protect.sh` is still included for manual use if needed.

---

## File Structure

```
v1.3.0/
├── ps2exe_tool.py          # Main application (readable source)
├── logo.png                # App logo
├── run.sh                  # Launch script (use this to run the tool)
├── protect.sh              # Optional: protect the source code
├── LICENSE                 # Proprietary license
└── README.md               # This file

After ./protect.sh:
├── ps2exe_tool.pyc         # Compiled binary (replaces ps2exe_tool.py)
└── venv/                   # Python virtual environment (auto-created)
```

---

## License

This software is proprietary. See [LICENSE](LICENSE) for full terms.

- Personal use only
- No modification or redistribution without permission
- Credit must be given to **Chorlyheang** in all copies

---

## Author

**Chorlyheang** — PS to EXE Converter v1.3.0

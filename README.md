

# Sentinel Agent

[**Download latest releases here**](https://github.com/matt-15/Sentinel-Agent/releases)

[**Find the full Sentinel Project here**](https://github.com/Roh00t/CSIT321-FYP-25-S3-07-Project-Sentinel)

Desktop application for forwarding Suricata/IDS alerts to the Sentinel platform.

## Features
- Multi-source monitoring (monitor multiple eve.json files)
- Real-time alert forwarding via WebSocket
- Persistent configuration
- Cross-platform support (Windows, Linux, macOS)
- Sample scripts are included, please see them for acceptable JSON formats!

---

## Installation

### Windows
1. Download `SentinelAgent.exe` from releases, or build from source:
	```cmd
	cd Sentinel-Agent
	build_windows.bat
	```
	The executable will be in `dist/SentinelAgent.exe`.
2. To run from source:
	```cmd
	python main.py
	```

### Linux
**Prerequisites:**
```bash
# Ubuntu/Debian
sudo apt-get install python3 python3-pip python3-tk python3-venv

# Fedora
sudo dnf install python3 python3-pip python3-tkinter

# Arch
sudo pacman -S python python-pip tk
```

**Run or Build:**
```bash
# Option 1: Run directly
cd Sentinel-Agent
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
python3 main.py

# Option 2: Build executable
cd Sentinel-Agent
chmod +x build_linux.sh
./build_linux.sh
chmod +x dist/SentinelAgent
./dist/SentinelAgent
```

### macOS
```bash
cd Sentinel-Agent
chmod +x build_macos.sh
./build_macos.sh
chmod +x dist/SentinelAgent
./dist/SentinelAgent
```

---

## Usage
1. Start the agent (executable or from source)
2. Click "Add Source" and select your Suricata/Snort3 output file (`.json` or `.txt`)
3. Enter your API key
4. Click "Start Selected" or "Start All" to begin forwarding alerts

**Note:** The agent accepts files with either `.json` or `.txt` or `.log` extension, but each line must be **valid JSON** (Snort3/Suricata `alert_json` output format). If your file is any other file format, please select "all files" in the dropdown

---

## Building Executables

**Important:** You must build on the target platform:
- Build Windows .exe on Windows
- Build Linux binary on Linux
- Build macOS app on macOS
PyInstaller does not support cross-compiling.

---

## Troubleshooting
- **tkinter errors:** Install with `sudo apt-get install python3-tk` (Linux)
- **venv errors:** Install with `sudo apt-get install python3-venv` (Linux)
- **Build errors:** Ensure you are using a virtual environment and have all dependencies installed
- **Connection errors:** Check your backend URL and internet connection
- **File format errors:** The agent requires each line in the selected file to be **valid JSON**. If you see repeated JSON errors in the log, check your Suricata/Snort3 output format.
- **Linux:** If you see `No module named 'tkinter'` after installing, delete and recreate your virtual environment:
	```bash
	rm -rf venv
	python3 -m venv venv
	source venv/bin/activate
	pip install --upgrade pip
	pip install -r requirements.txt
	```

---

## Development
```bash
pip install -r requirements.txt
python main.py  # Windows
python3 main.py  # Linux/macOS
```

---

## Support
For issues or questions, please open an issue on GitHub or contact the project maintainer.

# The Dude Winbox Launcher

A secure Batch script wrapper designed to launch MikroTik Winbox directly from **The Dude Client**, isolating local environment paths and default user credentials via a `.env` file.

---

## Features

- **Environment Isolation:** Keeps local paths and default login parameters out of version control via `.env`.
- **Flexible Execution:** Supports launching Winbox standalone or passing target device addresses automatically from The Dude.
- **Path & Quote Sanitization:** Handles spaces in directory paths and prevents string duplication errors in Windows Batch.

---

## Prerequisites

- **Windows OS**
- **MikroTik Winbox** (32-bit or 64-bit)
- **The Dude Client** (e.g., v6.42.1)

---

## Installation & Setup

1. **Clone or Download the Repository:**
   Place the project files in a persistent directory on your local machine (e.g., `C:\dude-winbox-launcher`).

   ```cmd
   git clone https://github.com/santiag0z/The-Dude-Winbox-Launcher.git
   ```

2. **Create the Environment File:**
   Copy `.env.example` to create a new file named `.env`:

   ```cmd
   copy .env.example .env
   ```

3. **Configure `.env`:**
   Open `.env` in any text editor and adjust your values:

   ```env
   # Path to Winbox executable
   WINBOX_PATH=C:\WinBox_Windows\winbox.exe

   # Default fallback credentials (optional)
   WINBOX_LOGIN=admin
   WINBOX_PASSWORD=admin
   ```

> **Security Warning:** Never commit your `.env` file to a public repository. Ensure `.env` is listed in your `.gitignore`.

---

## The Dude Client Configuration

Follow these steps to integrate the launcher into **The Dude Client**:

1. Open **The Dude Client**.
2. On the left sidebar menu, click on **Tools**.
3. Click the red **`+` (Add)** icon at the top of the Tools pane to create a new tool.
4. In the **Tool Configuration** window, configure the following fields:
   - **Type:** Select `execute`
   - **Name:** Enter `Winbox Launcher` _(or your preferred tool name)_
   - **Command:** Enter the path to your `.bat` script followed by the target device address variable:
     ```cmd
     "C:\The-Dude-Winbox-Launcher\launcher.bat" "[Device.FirstAddress]"
     ```
     _(Adjust `C:\The-Dude-Winbox-Launcher\launcher.bat` to match the exact location of the script on your machine)_.
   - **Device:** Select `MikroTik` or `all`
5. Click **Apply** and then **OK** to save.

---

## Usage

1. Right-click on any device item within your map or list inside **The Dude**.
2. Navigate to **Tools** → **Winbox Launcher**.
3. Winbox will launch automatically using the selected device's IP address (`[Device.FirstAddress]`).

---

## Disclaimer

Passing credentials or target parameters directly via CLI arguments to external executables can make parameters visible in the Windows Task Manager process table. Use appropriate access controls on host machines.

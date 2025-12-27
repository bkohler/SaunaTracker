# Development Environment Setup

To build the SaunaTracker for Garmin, you need the **Connect IQ SDK** and **Visual Studio Code**.

## 1. Prerequisites

### Java Development Kit (JDK)
The Connect IQ SDK Manager requires a Java Runtime Environment (JRE) or JDK (version 8 or 11 is recommended/standard, though newer versions often work).
*   **Check installation:** `java -version`
*   **Install (Ubuntu/Debian):** `sudo apt install default-jdk`

### Visual Studio Code
*   Install VS Code if not already present.

## 2. Garmin Connect IQ SDK

### Step A: Install the VS Code Extension
1.  Open VS Code.
2.  Go to the Extensions Marketplace (Ctrl+Shift+X).
3.  Search for **"Monkey C"** (by Garmin).
4.  Install the extension.

### Step B: Download the SDK
1.  In VS Code, press `Ctrl+Shift+P` (Command Palette).
2.  Type and select **"Monkey C: Verify Installation"** or **"Monkey C: Open SDK Manager"**.
3.  It will prompt you to download the SDK Manager if not found. Follow the instructions to download the `sdkmanager` executable.
4.  Once the SDK Manager is open:
    *   **Login:** You might need a Garmin Developer account (free).
    *   **Download SDK:** Select the latest SDK version (e.g., 7.x.x) and click "Download".
    *   **Download Devices:** Select the specific watch models you want to target (e.g., Fenix 7, Forerunner 965, Venu 3) or use a generic "default" device for testing.

### Step C: Generate a Developer Key
You need a developer key to sign your app.
1.  In VS Code, `Ctrl+Shift+P`.
2.  Type **"Monkey C: Generate a Developer Key"**.
3.  Save the `developer_key.der` file in a safe location (e.g., `~/.garmin/developer_key.der`).
    *   *Note: Don't lose this if you plan to publish to the store; updates require the same key.*

## 3. Cloudflare Workers (Backend - Later)

### Node.js & npm
Required for the Cloudflare `wrangler` CLI.
*   **Check installation:** `node -v`, `npm -v`
*   **Install (via mise/nvm recommended):** `mise use -g node@lts` or `nvm install --lts`.

### Wrangler CLI
*   **Install:** `npm install -g wrangler`
*   **Login:** `wrangler login` (Opens browser to auth with Cloudflare).

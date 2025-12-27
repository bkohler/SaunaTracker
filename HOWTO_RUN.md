# How to Run and Test SaunaTracker

## 1. Prerequisites
Ensure you have completed the [Environment Setup](SETUP.md), which includes:
*   Java JDK
*   Visual Studio Code with "Monkey C" Extension
*   Garmin Connect IQ SDK (via SDK Manager)
*   Developer Key (`developer_key.der`)

## 2. Building the Project
You can build the project from the command line or VS Code.

### VS Code (Recommended)
1.  Open the project folder in VS Code.
2.  Press `Ctrl+Shift+B` (Build Task).
3.  Select `monkeyc: Build for Device` -> `fenix7` (or your preferred device).
4.  Check the "Output" terminal for "BUILD SUCCESSFUL".

### Command Line
```bash
# Example build command (adjust paths as needed)
monkeyc -o bin/BSM.prg -f monkey.jungle -y developer_key -d fenix7_sim -w
```

## 3. Running in the Simulator
The Connect IQ Simulator allows you to test the app on your computer without a physical watch.

1.  **Launch:** In VS Code, press `F5` (or go to Run & Debug -> Start Debugging).
    *   *Note: Ensure the target device matches what you downloaded in the SDK Manager (e.g., fenix7).*
2.  **Controls:**
    *   **Select (Top Right):** Enter menus, confirm selections, start/stop timer.
    *   **Back (Bottom Right):** Go back, exit app.
    *   **Up/Menu (Middle Left):** Navigate up. Long-press for main menu (if applicable).
    *   **Down (Bottom Left):** Navigate down.
3.  **Simulating Data:**
    *   In the Simulator window, go to **Simulation** > **Activity Data**.
    *   Click "Playback File" or "Simulate Data" to generate fake Heart Rate readings. This verifies the HR display in the Session View.

## 4. App Workflow (Testing Guide)

### A. Configure a Sauna
1.  Open App -> Select **"Configure Saunas"**.
2.  Select **"[Add New]"**.
3.  A new sauna (e.g., "Sauna 123") is added to the list.
4.  Press **Back** to return to the Main Menu.

### B. Start a Session
1.  Select **"Start Session"**.
2.  Choose the sauna you just created.
3.  **Active Mode:** The timer starts. You see "Sauna Name", "Temp", and "Heart Rate".
4.  **Finish Round:** Press **Select**. Choose **"Finish Round"**.
5.  **Rest Mode:** Screen changes to "REST / Recover".
6.  **Next Round:** Press **Select**. Choose **"Start Next Round"**. The round counter increments.

### C. Save Session
1.  Press **Select** -> **"End Session"**.
2.  Select **"Save"**.
3.  The session is saved to the simulator's filesystem (a `.fit` file is generated in the simulator's temp directory).

## 5. Troubleshooting
*   **"Error reading PNG":** Ensure `resources/drawables/launcher_icon.png` is a valid PNG.
*   **"Permission Fit required":** Check `manifest.xml` for `<iq:uses-permission id="Fit"/>`.
*   **Simulator not opening:** Check that your `developer_key` path is correct in VS Code settings or the build command.

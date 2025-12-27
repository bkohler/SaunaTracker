# SaunaTracker Implementation Plan (Garmin First)

## Phase 1: Garmin App Core (UI & Configuration)
**Goal:** Create the standalone watch application structure, menu system, and local data management.
1.  **Project Init:** Initialize Connect IQ project (manifest, resources, app settings).
2.  **Sauna Manager:** Implement a class to manage sauna profiles (CRUD operations) using `Application.Storage`.
3.  **User Interface:**
    *   **Main Menu:** "Start Session", "Manage Saunas", "History".
    *   **Manage Saunas Menu:** Add new, Edit existing, Delete.
    *   **Input Handling:** Use generic pickers to set Temperature (C/F) and Name.

## Phase 2: Session Recording & FIT Integration
**Goal:** Build the active session experience and ensure data is saved to the native FIT file.
1.  **Session View:** Create the timer screen showing countdown/up, heart rate, and current sauna name.
2.  **Activity Lifecycle:** Implement `Toybox.ActivityRecording` (Start, Pause, Resume, Save, Discard).
3.  **FIT Contributions:** Use `Toybox.FitContributor` to write custom fields:
    *   `sauna_name` (String)
    *   `sauna_temp` (Float)
    *   `session_rounds` (Int)
4.  **Alerts:** Implement Vibe/Tone alerts for timer completion.

## Phase 3: Backend Foundation (Cloudflare Workers)
**Goal:** specific external backend to receive data (Developed after Watch App is stable).
1.  Initialize Cloudflare Worker project.
2.  Setup D1 Database (SQLite) with schema for Users, Saunas, and Sessions.
3.  Create API Endpoints (`POST /sync`, `GET /saunas`).

## Phase 4: Connectivity & Sync
**Goal:** Connect the standalone watch app to the cloud.
1.  **Auth Flow:** Implement a simple way to pair the watch with the user account (e.g., enter a short code or API key in App Settings).
2.  **Sync Logic:** Use `Toybox.Communications.makeWebRequest` to upload session data upon "Save".
3.  **Queueing:** Handle offline cases (store pending uploads in Storage and retry later).

## Phase 5: Polish & Refinement
**Goal:** UX improvements and multi-round support.
1.  **Multi-round Support:** Logic to handle "Sauna" -> "Cool Down" -> "Sauna" cycles.
2.  **UI Polish:** Custom icons, better layout for round watches.
3.  **Battery Optimization:** Ensure `onUpdate` is efficient.
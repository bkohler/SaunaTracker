# SaunaTracker Architecture

## 1. System Overview

SaunaTracker is a system designed to track sauna sessions using a Garmin wearable device. The system allows users to configure sauna profiles, record sessions (duration, temperature), store data in standard Garmin FIT files, and synchronize session data to a custom cloud backend hosted on Cloudflare Workers.

### Key Features
*   **Multi-Sauna Support:** Configure location, default temperature, and type.
*   **Session Tracking:** Countdown/Timer for sauna rounds.
*   **Activity Recording:** Native Garmin activity recording with FIT file integration.
*   **Cloud Sync:** Automatic synchronization of session data to a multi-user backend.

## 2. High-Level Architecture

```mermaid
graph LR
    subgraph "Garmin Device (Connect IQ)"
        UI[User Interface]
        Log[Logic & State]
        Rec[Activity Recording]
        Comms[Communications Module]
        Store[Local Storage]
    end

    subgraph "Garmin Ecosystem"
        GCM[Garmin Connect Mobile]
    end

    subgraph "Cloud Infrastructure (Cloudflare)"
        Worker[Cloudflare Worker API]
        D1[(D1 Database SQLite)]
    end

    UI --> Log
    Log --> Rec
    Rec -->|FIT Data| GCM
    Log -->|Settings| Store
    Log -->|JSON Data| Comms
    Comms -->|HTTPS via BLE| GCM
    GCM -->|HTTPS| Worker
    Worker --> D1
```

## 3. Component Details

### 3.1. Garmin Connect IQ App (Monkey C)

*   **Responsibility:** User interaction, timing, data recording, and API transmission.
*   **Modules:**
    *   `SaunaMenuDelegate`: Handles selection of saunas and settings.
    *   `SessionView`: Displays the active timer/countdown and current heart rate.
    *   `SessionRecorder`: Manages the `Toybox.ActivityRecording` session and writes Developer Fields (Sauna Name, Temp) to the FIT file.
    *   `SyncManager`: Queues and sends payload to the backend via `Toybox.Communications.makeWebRequest`.

### 3.2. Backend (Cloudflare Workers)

*   **Responsibility:** User management, data persistence, and API endpoints.
*   **Tech Stack:** TypeScript, Hono (lightweight router), Cloudflare D1 (SQLite).
*   **Security:** API Key or simple Token-based auth for the prototype.

## 4. Data Model (D1 / SQLite)

### `users`
| Field | Type | Description |
|-------|------|-------------|
| id | TEXT | Primary Key (UUID) |
| username | TEXT | Display name |
| api_token | TEXT | Secret token for device authentication |

### `saunas`
| Field | Type | Description |
|-------|------|-------------|
| id | TEXT | Primary Key (UUID) |
| user_id | TEXT | Foreign Key -> users.id |
| name | TEXT | e.g., "Gym Sauna", "Home" |
| temperature | INTEGER | Default temperature in Celsius |
| location | TEXT | Optional description |

### `sessions`
| Field | Type | Description |
|-------|------|-------------|
| id | TEXT | Primary Key (UUID) |
| user_id | TEXT | Foreign Key -> users.id |
| sauna_id | TEXT | Foreign Key -> saunas.id |
| start_time | INTEGER | Unix Timestamp |
| duration_sec | INTEGER | Duration in seconds |
| rounds | INTEGER | Number of sessions in this visit |
| avg_hr | INTEGER | Average Heart Rate |
| max_hr | INTEGER | Max Heart Rate |

## 5. API Specification

*   `POST /api/auth/register`: Create a new user.
*   `GET /api/saunas`: List configured saunas for the user.
*   `POST /api/saunas`: Create/Update a sauna profile.
*   `POST /api/sessions`: Upload a completed session summary.

## 6. FIT File Integration

The app will use `Toybox.FitContributor` to write custom data to the activity file:
*   **Field 1:** Sauna Name (String)
*   **Field 2:** Temperature (Number)
*   **Field 3:** Rounds (Number)

This allows the data to appear natively in Garmin Connect web/mobile as graphs or summary data.

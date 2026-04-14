# Master Build Plan: Wazipar Android Control Linkage

## Project Objective
Transform Wazipar from a web-only application into a system that can be comprehensively managed remotely via a native Android (Flutter) frontend. Key actions (templates, groups, campaigns, connection) performed on the phone will execute on the remote VPS.

## Phase 1: Server Authentication & API Proxy
- **Target**: `01-02-2026bt.wappbuzz.in (2)`
- Create a dedicated controller (e.g., `Android_API`) to handle stateless requests via API Key or JWT tokens.
- **Why**: The Android app acts as the user; we need a secure way to authenticate it against the PHP server.

## Phase 2: Remote Pairing Capability (Node.js)
- **Target**: `01-02-2026bt_wa` & PHP Server
- Expose an endpoint on the Node server to trigger `sock.requestPairingCode(phoneNumber)`.
- **Workflow**: Android sends Phone Number -> PHP routes to Node -> Node returns Pairing Code -> Android displays Code to User -> User enters in WhatsApp to connect the session remotely.

## Phase 3: Synchronizing Contact Lists & Templates
- **Target**: PHP Server & Android Local DB
- **API `POST /api/contacts`**: Read array of numbers from Android and trigger Wazipar `Whatsapp_contact` logic to create a server-side list. Server returns a `Mapped ID`.
- **API `POST /api/templates`**: Read button template JSON from Android, trigger `Whatsapp_button_template` logic, and map the return ID back to Android DB.

## Phase 4: Remote Campaign Execution
- **Target**: PHP Server
- **API `POST /api/campaigns`**: Take the `Mapped Contact ID` and `Mapped Template ID` from Android, form the payload, and submit it to `Whatsapp_bulk` logic. 
- Wazipar's existing CRON system (`node_cron` in Node server or PHP Server cron) will naturally pick up the campaign and execute it, distributing the status updates back into the DB (which Android can later fetch).

## Tracking System
Refer to these detailed docs for component logic:
- `01_Architecture.md`
- `02_Database_Mapping.md`
- `03_API_Integration.md`
- `04_Remote_Device_Linking.md`

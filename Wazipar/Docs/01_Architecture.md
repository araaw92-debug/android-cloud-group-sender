# Wazipar Architecture Overview

Wazipar system is divided into three primary components:

## 1. Android (Flutter) Application
The client-side interface that users will interact with. It contains local databases (SQLite/Room) to store local copies of contacts, templates, and campaign history. 
**Role**: Sends instructions to the server via APIs.

## 2. Main Server (PHP / CodeIgniter 4) - `01-02-2026bt.wappbuzz.in (2)`
This is the core business logic server. It hosts the user dashboard, manages the MySQL database, processes cron jobs, and manages users and campaigns.
**Role**: Acts as the middleman between the Android App and the WhatsApp server. Exposes API endpoints for the Android app.

## 3. WhatsApp Engine (Node.js) - `01-02-2026bt_wa`
This server uses the `@whiskeysockets/baileys` library to connect directly to WhatsApp servers.
**Role**: Handles QR code generation, pairing code requests, message sending, and listening to WhatsApp events. It communicates with the PHP server generally via Webhooks or Direct internal HTTP calls.

## How they communicate:
`Android App` ---> (REST APIs with Auth Token) ---> `PHP Server` ---> (Internal HTTP/Socket) ---> `Node.js Server` ---> `WhatsApp Network`

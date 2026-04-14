# System Overview

This project has 3 main parts:

1. Android app
2. WhatsApp engine server
3. Wazipar/PHP panel and database

## Main purpose

The Android app is used to:

- connect a WhatsApp account
- import and sync contacts
- create message templates
- launch campaigns
- send plain text and template messages

The Node.js WhatsApp engine is used to:

- create WhatsApp instances
- generate pairing codes and QR codes
- check WhatsApp session health
- store synced contacts/templates in MySQL
- send messages through the connected WhatsApp session

The Wazipar PHP/panel side is used to:

- provide the panel/database ecosystem
- keep account/session/template/contact data in MySQL
- support the broader Wazipar product structure

## Current live connection model

The Android app talks directly to the Node.js engine using HTTP.

Base URL in app:

- `http://108.61.183.9:7708`

The engine uses the same MySQL database as Wazipar:

- database: `wappbuzz`

## Important connection idea

The app does not send WhatsApp messages by itself.
It always sends requests to the Node engine.
The Node engine sends messages using the linked WhatsApp session.

## High-level runtime flow

1. User opens app
2. App loads saved local contacts/templates/linked instance
3. User connects WhatsApp
4. Engine creates a fresh instance
5. App requests pair code or QR
6. WhatsApp account gets linked
7. App saves linked instance locally
8. Contacts are imported locally and synced to server
9. Templates are created locally and synced to server
10. Campaign uses saved linked instance and hits `/api/send`

## Current key folders

Android app:

- [Bulksenderformarketingagent](/d:/android%20cloud%20api/Bulksenderformarketingagent)

WhatsApp engine:

- [01-02-2026bt_wa](/d:/android%20cloud%20api/Wazipar/01-02-2026bt_wa)

PHP/Wazipar panel:

- [01-02-2026bt.wappbuzz.in (2)](</d:/android cloud api/Wazipar/01-02-2026bt.wappbuzz.in (2)>)

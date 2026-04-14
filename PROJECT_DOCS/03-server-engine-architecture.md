# Server Engine Architecture

## Main server file

Main engine entry:

- [app.js](/d:/android%20cloud%20api/Wazipar/01-02-2026bt_wa/app.js)

This file:

- registers API endpoints
- talks to the database
- creates and manages WhatsApp sessions
- sends messages
- stores templates and contacts

## Config file

Engine config:

- [config.js](/d:/android%20cloud%20api/Wazipar/01-02-2026bt_wa/config.js)

Important values:

- port: `7708`
- frontend: `http://108.61.183.9:7708`
- database host: `localhost`
- database: `wappbuzz`
- DB user: `wappbuzz`

## WhatsApp engine core

Important engine support files:

- [waziper](/d:/android%20cloud%20api/Wazipar/01-02-2026bt_wa/waziper)

This layer handles:

- Baileys socket connection
- QR/pair code generation
- session health checks
- media/message formatting
- actual WhatsApp sending

## Important endpoints

Session and connection:

- `/api/create_instance`
- `/get_paircode`
- `/get_qrcode`
- `/session/health`
- `/instance`
- `/logout`

Sync:

- `/api/sync_contacts`
- `/api/sync_templates`

Sending:

- `/api/send`
- `/send_message`
- `/direct_send_message`

## Database usage

Main DB tables used by the engine:

- `sp_team`
- `sp_accounts`
- `sp_whatsapp_sessions`
- `sp_whatsapp_contacts`
- `sp_whatsapp_phone_numbers`
- `sp_whatsapp_template`
- `sp_whatsapp_webhook`

## Current deployment path on server

Live engine path:

- `/opt/waziper-engine`

Process manager:

- `pm2`

Process name:

- `waziper-engine`

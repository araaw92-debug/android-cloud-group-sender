# API Flow Map

## Base URL

App calls:

- `http://108.61.183.9:7708`

## 1. Connect WhatsApp

App file:

- [whatsapp_api_service.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/whatsapp/services/whatsapp_api_service.dart)

Flow:

1. `GET /api/create_instance`
2. `GET /get_paircode`
3. `GET /get_qrcode`
4. `GET /session/health`

Purpose:

- create fresh instance
- get pair code
- fallback to QR if needed
- confirm session connected

## 2. Sync contacts

App file:

- [server_sync_service.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/sync/services/server_sync_service.dart)

Endpoint:

- `POST /api/sync_contacts`

Payload shape:

- `access_token`
- `group_name`
- `source`
- `contacts[]`

## 3. Sync templates

App file:

- [server_sync_service.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/sync/services/server_sync_service.dart)

Endpoint:

- `POST /api/sync_templates`

Payload shape:

- `access_token`
- `name`
- `title`
- `caption`
- `footer`
- `image_url`
- `buttons[]`

Current expected response:

- `server_template_id` as UUID-style string
- `template_row_id` as DB numeric ID

## 4. Plain message campaign

App files:

- [campaign_wizard_screen.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/campaigns/screens/campaign_wizard_screen.dart)
- [campaign_send_service.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/campaigns/services/campaign_send_service.dart)

Endpoint:

- `POST /api/send`

Payload:

- `access_token`
- `instance_id`
- `number`
- `type = text`
- `message`

## 5. Template message campaign

Endpoint:

- `POST /api/send`

Payload:

- `access_token`
- `instance_id`
- `number`
- `type = template`
- `template_id`

Important:

- `template_id` should be the UUID-style `sp_whatsapp_template.ids`
- old numeric row IDs can fail unless compatibility fallback is present

## 6. Linked account lookup

Current app behavior:

- first uses saved linked instance from local storage
- then may fall back to server checks
- direct `/api/active_instance` dependency was reduced because that endpoint was unstable in live runtime

# Templates And Campaign Flow

## Template creation in app

Template create UI:

- [create_template_screen.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/templates/screens/create_template_screen.dart)

Template local model:

- [button_template_model.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/data/models/button_template_model.dart)

Template local persistence:

- [template_storage.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/data/local/template_storage.dart)

## Template sync to server

Service:

- [server_sync_service.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/sync/services/server_sync_service.dart)

Server endpoint:

- [app.js](/d:/android%20cloud%20api/Wazipar/01-02-2026bt_wa/app.js:859)

DB table:

- `sp_whatsapp_template`

Stored fields:

- `ids`
- `team_id`
- `type`
- `name`
- `data`
- `changed`
- `created`

## Template send campaign

Campaign service:

- [campaign_send_service.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/campaigns/services/campaign_send_service.dart)

Flow:

1. resolve linked `instance_id`
2. resolve template ID
3. if old template has numeric `serverId`, re-sync template
4. send each target number to `/api/send`

## Important bug that was fixed

Old problem:

- template sync returned numeric DB row ID
- template send expected UUID-style `ids`

Effect:

- plain text campaigns worked
- template campaigns failed

Current fix:

- sync returns UUID-style `server_template_id`
- campaign service re-syncs old numeric templates automatically
- server has compatibility lookup fallback

## Plain text vs template path

Plain text:

- `type = text`
- uses `message`

Template:

- `type = template`
- uses `template_id`
- server loads saved template data from DB

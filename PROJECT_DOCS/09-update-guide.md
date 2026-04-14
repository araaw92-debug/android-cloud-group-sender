# Update Guide

## When updating Android app UI only

Steps:

1. edit Flutter files
2. build APK
3. install on device
4. test affected screen

## When updating contacts flow

Check these files:

- [contact_groups_screen.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/contacts/screens/contact_groups_screen.dart)
- [contact_storage.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/data/local/contact_storage.dart)
- [server_sync_service.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/sync/services/server_sync_service.dart)
- [app.js](/d:/android%20cloud%20api/Wazipar/01-02-2026bt_wa/app.js)

## When updating template flow

Check these files:

- [create_template_screen.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/templates/screens/create_template_screen.dart)
- [template_storage.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/data/local/template_storage.dart)
- [campaign_send_service.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/campaigns/services/campaign_send_service.dart)
- [server_sync_service.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/sync/services/server_sync_service.dart)
- [app.js](/d:/android%20cloud%20api/Wazipar/01-02-2026bt_wa/app.js)

## When updating pairing flow

Check:

- [whatsapp_connect_screen.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/whatsapp/screens/whatsapp_connect_screen.dart)
- [whatsapp_api_service.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/whatsapp/services/whatsapp_api_service.dart)
- [linked_whatsapp_storage.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/data/local/linked_whatsapp_storage.dart)
- [app.js](/d:/android%20cloud%20api/Wazipar/01-02-2026bt_wa/app.js)

## When updating send flow

Check:

- [campaign_wizard_screen.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/campaigns/screens/campaign_wizard_screen.dart)
- [campaign_send_service.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/campaigns/services/campaign_send_service.dart)
- [server_sync_service.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/sync/services/server_sync_service.dart)
- [app.js](/d:/android%20cloud%20api/Wazipar/01-02-2026bt_wa/app.js)

## Safe update checklist

Before deploy:

1. confirm app file changes
2. confirm server file changes
3. confirm API payloads still match
4. confirm template ID behavior
5. confirm linked instance fallback still works

After deploy:

1. connect WhatsApp
2. import one contact group
3. create one template
4. send one plain text campaign
5. send one template campaign
6. verify home screen linked number

## Important known notes

- plain text campaign path is stable
- template campaign depends on correct `server_template_id`
- local persistence now exists for contacts/templates/linked instance
- live engine may still log `GET /api/active_instance` 404 if an old app build is running

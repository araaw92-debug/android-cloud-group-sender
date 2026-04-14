# Android App Architecture

## Entry point

Main app bootstrap:

- [main.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/main.dart)

What it does:

- initializes Flutter bindings
- loads saved contacts from local storage
- loads saved templates from local storage
- launches the app UI

## Main feature areas

Important feature folders:

- [auth](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/auth)
- [home](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/home)
- [whatsapp](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/whatsapp)
- [contacts](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/contacts)
- [templates](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/templates)
- [campaigns](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/campaigns)
- [sync](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/sync)

## Home screen

Home UI:

- [home_screen.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/home/screens/home_screen.dart)

Responsibilities:

- shows the main cards
- loads linked WhatsApp state
- shows `WhatsApp Linked` when account is connected
- opens contacts/templates/campaign/connect screens

## WhatsApp connect flow

Main files:

- [whatsapp_connect_screen.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/whatsapp/screens/whatsapp_connect_screen.dart)
- [whatsapp_api_service.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/whatsapp/services/whatsapp_api_service.dart)
- [linked_whatsapp_storage.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/data/local/linked_whatsapp_storage.dart)

Responsibilities:

- gets a fresh instance from server
- requests pair code
- requests QR code fallback
- polls session health
- saves linked instance locally
- updates home screen linked state

## Contacts

Main files:

- [contact_groups_screen.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/contacts/screens/contact_groups_screen.dart)
- [csv_import_screen.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/contacts/csv_import/screens/csv_import_screen.dart)
- [vcf_import_screen.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/contacts/vcf_import/screens/vcf_import_screen.dart)
- [sheets_import_screen.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/contacts/sheets_import/screens/sheets_import_screen.dart)

Local storage:

- [contact_storage.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/data/local/contact_storage.dart)
- [contact_group_model.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/data/models/contact_group_model.dart)

## Templates

Main files:

- [create_template_screen.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/templates/screens/create_template_screen.dart)
- [template_library_screen.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/templates/screens/template_library_screen.dart)

Local storage:

- [template_storage.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/data/local/template_storage.dart)
- [button_template_model.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/data/models/button_template_model.dart)

## Campaign sending

Main files:

- [campaign_wizard_screen.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/campaigns/screens/campaign_wizard_screen.dart)
- [campaign_send_service.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/campaigns/services/campaign_send_service.dart)
- [server_sync_service.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/sync/services/server_sync_service.dart)

Responsibilities:

- resolve the active linked instance
- normalize phone numbers
- dedupe numbers
- send plain message campaigns
- send template campaigns
- re-sync old templates if they still have numeric server IDs

## Network layer

Main file:

- [api_client.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/core/network/api_client.dart)

Responsibilities:

- defines base URL
- defines access token
- wraps GET/POST calls
- returns parsed JSON

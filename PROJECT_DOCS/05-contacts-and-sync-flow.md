# Contacts And Sync Flow

## Contact import sources

Main contact import screen:

- [contact_groups_screen.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/contacts/screens/contact_groups_screen.dart)

Supported sources:

- phone contacts
- CSV
- VCF
- sheets

## Local save flow

Local save files:

- [contact_storage.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/data/local/contact_storage.dart)
- [contact_group_model.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/data/models/contact_group_model.dart)

What happens:

1. contacts are parsed in app
2. group is created locally
3. group is persisted in shared preferences
4. duplicate group names from same source are upserted

## Server sync flow

Service file:

- [server_sync_service.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/sync/services/server_sync_service.dart)

Server endpoint:

- [app.js](/d:/android%20cloud%20api/Wazipar/01-02-2026bt_wa/app.js:774)

DB write flow:

1. create row in `sp_whatsapp_contacts`
2. create rows in `sp_whatsapp_phone_numbers`

## Send-time number handling

Campaign file:

- [campaign_send_service.dart](/d:/android%20cloud%20api/Bulksenderformarketingagent/lib/features/campaigns/services/campaign_send_service.dart)

Before sending:

- numbers are cleaned
- non-digit characters are removed
- country code is prefixed if needed
- duplicates are removed

This is why synced lists should not send the same number repeatedly in one run.

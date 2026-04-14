# Database and Entity Mapping

To achieve seamless synchronization between the Android App and the PHP Server, we need a mapping strategy. The Android app will have its own local IDs, but must reference Server IDs once synced.

## 1. Contact Lists Mapping
When a user creates a contact list in Android:
1. Android generates a local record (e.g., `local_id = 1`).
2. Android calls API `/whatsapp_contact/save`.
3. Server creates group and returns `server_group_id`.
4. Android updates its local record: `server_mapped_id = server_group_id`.
*If Contacts are added to the list, the Android app sends the payload referencing `server_group_id`.*

## 2. Templates Mapping (Custom Buttons)
For Custom Button Templates:
1. Android UI helps design the Button layout.
2. Call API `/whatsapp_button_template/save`.
3. Server saves the JSON struct of the template and returns `server_template_id`.
4. Android retains this ID. When triggering campaigns, it passes this `server_template_id`.

## 3. Campaign Mapping
For Campaigns created directly on Android:
1. Android collects: `mapped_group_ids`, `mapped_template_id`, schedule time.
2. Android calls `/whatsapp_bulk/save`.
3. Server schedules the campaign. Android marks local campaign status as `Synced`.

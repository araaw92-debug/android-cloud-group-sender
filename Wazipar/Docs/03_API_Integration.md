# API Integration Plan

The PHP server needs to expose RESTful APIs for the Android app. If Wazipar doesn't have a dedicated `Api.php` controller for these actions, we must create a proxy or custom module inside `inc/core/Admin_API` or a new `Android_API` module.

## Required API Endpoints

### 1. Contacts API (`POST /api/contacts/create`)
- **Input**: `name`, `user_id`, array of `phone_numbers`.
- **Action**: Triggers the `Whatsapp_contact` library to store numbers, associates them with the `user_id`.
- **Output**: `{ status: 'success', server_group_id: 123 }`

### 2. Button Template API (`POST /api/templates/button/create`)
- **Input**: `template_name`, `body_text`, `footer_text`, `buttons` [{type: 'reply', text: 'Yes'}].
- **Action**: Parses JSON and saves it via `Whatsapp_button_template` logic.
- **Output**: `{ status: 'success', server_template_id: 456 }`

### 3. Campaign API (`POST /api/campaigns/send`)
- **Input**: `campaign_name`, `server_group_id`, `server_template_id`, `schedule_time`.
- **Action**: Schedules the campaign in the PHP database. The existing server-side cron job will pick this up and send it to the Node.js server.
- **Output**: `{ status: 'success', campaign_id: 789 }`

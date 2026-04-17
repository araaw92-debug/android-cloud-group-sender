# Reseller Panel Worker

Cloudflare Worker for:

- Admin dashboard
- Reseller dashboard
- Yearly and lifetime plan activation
- User deactivation
- Reseller allow/block management
- Firestore-backed activation logs and stats

## Routes

- `/`
- `/admin`
- `/reseller`

## Firestore Collections

- `reseller_accounts`
- `subscription_customers`
- `activation_logs`
- `users`

## Required Secrets

- `FIREBASE_PRIVATE_KEY`
- `ADMIN_PASSWORD`
- `SESSION_SECRET`

## Deploy

```bash
wrangler deploy
```

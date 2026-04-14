# Deployment And Server Setup

## Current server

Reference:

- [server_info.txt](/d:/android%20cloud%20api/vultr_details/server_info.txt)

Current host:

- `108.61.183.9`

OS:

- Alma Linux 8 x64

## Engine deployment location

Local source:

- [01-02-2026bt_wa](/d:/android%20cloud%20api/Wazipar/01-02-2026bt_wa)

Server target:

- `/opt/waziper-engine`

## PM2

Process name:

- `waziper-engine`

Useful commands:

```bash
pm2 describe waziper-engine
pm2 logs waziper-engine --lines 100
pm2 restart waziper-engine
pm2 save
```

## Deploy pattern

Typical update flow:

1. edit local source
2. copy changed files to server
3. run syntax check
4. restart PM2
5. test API endpoint

Example file deploy:

```powershell
scp -i C:\Users\Abuzar\.ssh\vultr_ed25519 "D:\android cloud api\Wazipar\01-02-2026bt_wa\app.js" root@108.61.183.9:/opt/waziper-engine/app.js
ssh -i C:\Users\Abuzar\.ssh\vultr_ed25519 root@108.61.183.9 "node -c /opt/waziper-engine/app.js; pm2 restart waziper-engine; pm2 save"
```

## Engine config file

Config:

- [config.js](/d:/android%20cloud%20api/Wazipar/01-02-2026bt_wa/config.js)

Important settings:

- `frontend`
- `port`
- `database`
- `prefix`

## App deployment

Build command:

```powershell
flutter build apk
```

APK output:

- [app-release.apk](/d:/android%20cloud%20api/Bulksenderformarketingagent/build/app/outputs/flutter-apk/app-release.apk)

Install command:

```powershell
adb install -r "D:\android cloud api\Bulksenderformarketingagent\build\app\outputs\flutter-apk\app-release.apk"
```

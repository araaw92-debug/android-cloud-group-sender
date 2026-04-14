# Remote WhatsApp Linking (via Number & Code)

Instead of forcing users to scan a QR code from the Android phone (which requires a secondary device), users can enter their phone number to receive a pairing code.

## Flow:
1. **User enters Phone Number** in the Android App.
2. Android calls API `/api/whatsapp/request_pairing_code` with the phone number.
3. PHP Server forwards the request to the Node.js Server (`01-02-2026bt_wa`).
4. Node.js server uses Baileys logic:
   ```javascript
   if (!sock.authState.creds.me) {
      const code = await sock.requestPairingCode(phoneNumber)
      return code; // Format: 'ABCD-1234'
   }
   ```
5. Node.js returns the code to PHP -> PHP returns it to Android.
6. **Android App displays the Pairing Code** (e.g., "XYZ-1234") to the user.
7. The user opens their WhatsApp -> Linked Devices -> Link with Phone Number -> enters the code.
8. WhatsApp connects seamlessly!
9. Server saves auth sessions internally in `01-02-2026bt_wa/sessions`.

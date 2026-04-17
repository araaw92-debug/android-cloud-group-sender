const TOKEN_TTL_MS = 55 * 60 * 1000;
let cachedAccessToken = null;
let cachedAccessTokenExpiry = 0;

function json(data, init = {}) {
  const headers = new Headers(init.headers || {});
  headers.set("content-type", "application/json; charset=utf-8");
  headers.set("cache-control", "no-store");
  return new Response(JSON.stringify(data, null, 2), { ...init, headers });
}

function html(content, init = {}) {
  const headers = new Headers(init.headers || {});
  headers.set("content-type", "text/html; charset=utf-8");
  headers.set("cache-control", "no-store");
  return new Response(content, { ...init, headers });
}

function normalizeEmail(email) {
  return String(email || "").trim().toLowerCase();
}

function docIdFromEmail(email) {
  return (
    normalizeEmail(email)
      .replace(/[^a-z0-9]+/g, "_")
      .replace(/^_+|_+$/g, "") || "unknown"
  );
}

function escapeHtml(value) {
  return String(value || "")
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;")
    .replace(/'/g, "&#39;");
}

function parseCookies(request) {
  const header = request.headers.get("cookie") || "";
  return Object.fromEntries(
    header
      .split(";")
      .map((item) => item.trim())
      .filter(Boolean)
      .map((item) => {
        const index = item.indexOf("=");
        return [
          index >= 0 ? item.slice(0, index) : item,
          decodeURIComponent(index >= 0 ? item.slice(index + 1) : ""),
        ];
      })
  );
}

function createSessionCookie(env, token, maxAgeSeconds = 60 * 60 * 24 * 7) {
  const name = env.COOKIE_NAME || "reseller_panel_session";
  return `${name}=${encodeURIComponent(token)}; Path=/; HttpOnly; SameSite=Lax; Max-Age=${maxAgeSeconds}; Secure`;
}

function clearSessionCookie(env) {
  const name = env.COOKIE_NAME || "reseller_panel_session";
  return `${name}=; Path=/; HttpOnly; SameSite=Lax; Max-Age=0; Secure`;
}

function base64UrlEncodeBytes(bytes) {
  let binary = "";
  for (const byte of bytes) binary += String.fromCharCode(byte);
  return btoa(binary).replace(/\+/g, "-").replace(/\//g, "_").replace(/=+$/g, "");
}

function base64UrlEncodeString(text) {
  return base64UrlEncodeBytes(new TextEncoder().encode(text));
}

function decodeBase64UrlToBytes(value) {
  const normalized = value.replace(/-/g, "+").replace(/_/g, "/");
  const padding = "=".repeat((4 - (normalized.length % 4 || 4)) % 4);
  return Uint8Array.from(atob(normalized + padding), (char) => char.charCodeAt(0));
}

function decodeBase64UrlToString(value) {
  return new TextDecoder().decode(decodeBase64UrlToBytes(value));
}

function pemToArrayBuffer(pem) {
  const body = pem
    .replace(/-----BEGIN PRIVATE KEY-----/g, "")
    .replace(/-----END PRIVATE KEY-----/g, "")
    .replace(/\s+/g, "");
  const binary = atob(body);
  const bytes = new Uint8Array(binary.length);
  for (let i = 0; i < binary.length; i += 1) {
    bytes[i] = binary.charCodeAt(i);
  }
  return bytes.buffer;
}

async function importPrivateKey(pem) {
  return crypto.subtle.importKey(
    "pkcs8",
    pemToArrayBuffer(pem),
    { name: "RSASSA-PKCS1-v1_5", hash: "SHA-256" },
    false,
    ["sign"]
  );
}

async function signJwt(payload, privateKeyPem) {
  const header = { alg: "RS256", typ: "JWT" };
  const encodedHeader = base64UrlEncodeString(JSON.stringify(header));
  const encodedPayload = base64UrlEncodeString(JSON.stringify(payload));
  const unsigned = `${encodedHeader}.${encodedPayload}`;
  const key = await importPrivateKey(privateKeyPem);
  const signature = await crypto.subtle.sign(
    "RSASSA-PKCS1-v1_5",
    key,
    new TextEncoder().encode(unsigned)
  );
  return `${unsigned}.${base64UrlEncodeBytes(new Uint8Array(signature))}`;
}

async function getFirebaseAccessToken(env) {
  if (cachedAccessToken && Date.now() < cachedAccessTokenExpiry) {
    return cachedAccessToken;
  }

  const now = Math.floor(Date.now() / 1000);
  const assertion = await signJwt(
    {
      iss: env.FIREBASE_CLIENT_EMAIL,
      sub: env.FIREBASE_CLIENT_EMAIL,
      aud: "https://oauth2.googleapis.com/token",
      scope: "https://www.googleapis.com/auth/datastore",
      iat: now,
      exp: now + 3600,
    },
    env.FIREBASE_PRIVATE_KEY
  );

  const response = await fetch("https://oauth2.googleapis.com/token", {
    method: "POST",
    headers: { "content-type": "application/x-www-form-urlencoded" },
    body: new URLSearchParams({
      grant_type: "urn:ietf:params:oauth:grant-type:jwt-bearer",
      assertion,
    }),
  });

  if (!response.ok) {
    throw new Error(`Failed to get Firebase access token: ${await response.text()}`);
  }

  const tokenJson = await response.json();
  cachedAccessToken = tokenJson.access_token;
  cachedAccessTokenExpiry = Date.now() + TOKEN_TTL_MS;
  return cachedAccessToken;
}

async function firestoreRequest(env, path, init = {}) {
  const token = await getFirebaseAccessToken(env);
  const url = `https://firestore.googleapis.com/v1/projects/${env.FIREBASE_PROJECT_ID}/databases/(default)/documents/${path}`;
  const headers = new Headers(init.headers || {});
  headers.set("authorization", `Bearer ${token}`);
  if (init.body && !headers.has("content-type")) {
    headers.set("content-type", "application/json; charset=utf-8");
  }
  const response = await fetch(url, { ...init, headers });
  if (!response.ok) {
    throw new Error(`Firestore request failed (${response.status}): ${await response.text()}`);
  }
  return response.status === 204 ? null : response.json();
}

function toFirestoreValue(value) {
  if (value === null || value === undefined) return { nullValue: null };
  if (typeof value === "string") return { stringValue: value };
  if (typeof value === "boolean") return { booleanValue: value };
  if (typeof value === "number") {
    return Number.isInteger(value)
      ? { integerValue: String(value) }
      : { doubleValue: value };
  }
  if (value instanceof Date) return { timestampValue: value.toISOString() };
  if (Array.isArray(value)) return { arrayValue: { values: value.map(toFirestoreValue) } };
  if (typeof value === "object") {
    const fields = {};
    for (const [key, nested] of Object.entries(value)) {
      fields[key] = toFirestoreValue(nested);
    }
    return { mapValue: { fields } };
  }
  return { stringValue: String(value) };
}

function fromFirestoreValue(value) {
  if ("stringValue" in value) return value.stringValue;
  if ("integerValue" in value) return Number(value.integerValue);
  if ("doubleValue" in value) return Number(value.doubleValue);
  if ("booleanValue" in value) return Boolean(value.booleanValue);
  if ("timestampValue" in value) return value.timestampValue;
  if ("nullValue" in value) return null;
  if ("arrayValue" in value) return (value.arrayValue.values || []).map(fromFirestoreValue);
  if ("mapValue" in value) return fromFirestoreDocument({ fields: value.mapValue.fields || {} });
  return null;
}

function toFirestoreDocument(data) {
  const fields = {};
  for (const [key, value] of Object.entries(data)) {
    fields[key] = toFirestoreValue(value);
  }
  return { fields };
}

function fromFirestoreDocument(document) {
  const output = {};
  for (const [key, value] of Object.entries(document.fields || {})) {
    output[key] = fromFirestoreValue(value);
  }
  if (document.name) {
    output._documentName = document.name;
    output._documentId = document.name.split("/").pop();
  }
  return output;
}

function stripDocumentMeta(document) {
  const cleaned = { ...(document || {}) };
  delete cleaned._documentName;
  delete cleaned._documentId;
  return cleaned;
}

async function listCollection(env, collectionName) {
  const result = await firestoreRequest(env, collectionName);
  return (result.documents || []).map(fromFirestoreDocument);
}

async function setDocument(env, collectionName, docId, data) {
  return firestoreRequest(env, `${collectionName}/${docId}`, {
    method: "PATCH",
    body: JSON.stringify(toFirestoreDocument(data)),
  });
}

async function updateDocumentByName(env, documentName, data) {
  const prefix = `projects/${env.FIREBASE_PROJECT_ID}/databases/(default)/documents/`;
  const relative = documentName.startsWith(prefix)
    ? documentName.slice(prefix.length)
    : documentName;
  return firestoreRequest(env, relative, {
    method: "PATCH",
    body: JSON.stringify(toFirestoreDocument(data)),
  });
}

async function createDocument(env, collectionName, data) {
  return firestoreRequest(env, collectionName, {
    method: "POST",
    body: JSON.stringify(toFirestoreDocument(data)),
  });
}

async function deleteDocumentByName(env, documentName) {
  const prefix = `projects/${env.FIREBASE_PROJECT_ID}/databases/(default)/documents/`;
  const relative = documentName.startsWith(prefix)
    ? documentName.slice(prefix.length)
    : documentName;
  return firestoreRequest(env, relative, {
    method: "DELETE",
  });
}

async function queryByField(env, collectionName, field, value) {
  const token = await getFirebaseAccessToken(env);
  const url = `https://firestore.googleapis.com/v1/projects/${env.FIREBASE_PROJECT_ID}/databases/(default)/documents:runQuery`;
  const response = await fetch(url, {
    method: "POST",
    headers: {
      authorization: `Bearer ${token}`,
      "content-type": "application/json; charset=utf-8",
    },
    body: JSON.stringify({
      structuredQuery: {
        from: [{ collectionId: collectionName }],
        where: {
          fieldFilter: {
            field: { fieldPath: field },
            op: "EQUAL",
            value: toFirestoreValue(value),
          },
        },
        limit: 50,
      },
    }),
  });

  if (!response.ok) {
    throw new Error(`Firestore query failed: ${await response.text()}`);
  }

  const rows = await response.json();
  return rows.filter((item) => item.document).map((item) => fromFirestoreDocument(item.document));
}

async function sha256Hex(text) {
  const digest = await crypto.subtle.digest(
    "SHA-256",
    new TextEncoder().encode(text)
  );
  return Array.from(new Uint8Array(digest))
    .map((value) => value.toString(16).padStart(2, "0"))
    .join("");
}

async function signSession(env, payload) {
  const key = await crypto.subtle.importKey(
    "raw",
    new TextEncoder().encode(env.SESSION_SECRET),
    { name: "HMAC", hash: "SHA-256" },
    false,
    ["sign"]
  );
  const header = base64UrlEncodeString(JSON.stringify({ alg: "HS256", typ: "JWT" }));
  const body = base64UrlEncodeString(JSON.stringify(payload));
  const unsigned = `${header}.${body}`;
  const signature = await crypto.subtle.sign(
    "HMAC",
    key,
    new TextEncoder().encode(unsigned)
  );
  return `${unsigned}.${base64UrlEncodeBytes(new Uint8Array(signature))}`;
}

async function verifySession(env, token) {
  if (!token) return null;
  const parts = token.split(".");
  if (parts.length !== 3) return null;

  const [header, body, signature] = parts;
  const key = await crypto.subtle.importKey(
    "raw",
    new TextEncoder().encode(env.SESSION_SECRET),
    { name: "HMAC", hash: "SHA-256" },
    false,
    ["verify"]
  );
  const isValid = await crypto.subtle.verify(
    "HMAC",
    key,
    decodeBase64UrlToBytes(signature),
    new TextEncoder().encode(`${header}.${body}`)
  );

  if (!isValid) return null;

  const payload = JSON.parse(decodeBase64UrlToString(body));
  if (payload.exp && Date.now() > payload.exp) return null;
  return payload;
}

async function getSession(request, env) {
  const cookies = parseCookies(request);
  return verifySession(env, cookies[env.COOKIE_NAME || "reseller_panel_session"]);
}

async function requireSession(request, env, role) {
  const session = await getSession(request, env);
  if (!session || (role && session.role !== role)) {
    throw new Error("Unauthorized");
  }
  return session;
}

async function getResellerByEmail(env, email) {
  const docs = await queryByField(env, "reseller_accounts", "email", normalizeEmail(email));
  return docs[0] || null;
}

async function readBody(request) {
  const contentType = request.headers.get("content-type") || "";
  if (contentType.includes("application/json")) {
    return request.json();
  }
  const formData = await request.formData();
  return Object.fromEntries(
    Array.from(formData.entries()).map(([key, value]) => [key, String(value)])
  );
}

async function activateSubscription(env, options) {
  const targetEmail = normalizeEmail(options.targetEmail);
  const plan = options.plan === "lifetime" ? "lifetime" : "yearly";
  const now = new Date();
  const expiresAt =
    plan === "yearly"
      ? new Date(now.getTime() + 365 * 24 * 60 * 60 * 1000).toISOString()
      : "";

  const payload = {
    email: targetEmail,
    plan,
    subscriptionStatus: "active",
    activatedAt: now.toISOString(),
    expiresAt,
    activatedByRole: options.actorRole,
    activatedByEmail: options.actorEmail,
    resellerId: options.resellerId || "",
    resellerEmail: options.resellerEmail || "",
    updatedAt: now.toISOString(),
  };

  await setDocument(env, "subscription_customers", docIdFromEmail(targetEmail), payload);

  const users = await queryByField(env, "users", "email", targetEmail).catch(() => []);
  for (const user of users) {
    const cleanedUser = stripDocumentMeta(user);
    await updateDocumentByName(env, user._documentName, {
      ...cleanedUser,
      email: targetEmail,
      plan,
      subscriptionStatus: "active",
      subscriptionExpiresAt: expiresAt,
      activatedByRole: options.actorRole,
      activatedByEmail: options.actorEmail,
      resellerEmail: options.resellerEmail || "",
      updatedAt: now.toISOString(),
    });
  }

  await createDocument(env, "activation_logs", {
    userEmail: targetEmail,
    plan,
    action: "activate",
    actorRole: options.actorRole,
    actorEmail: options.actorEmail,
    resellerId: options.resellerId || "",
    resellerEmail: options.resellerEmail || "",
    status: "active",
    createdAt: now.toISOString(),
  });

  return payload;
}

async function deactivateSubscription(env, options) {
  const targetEmail = normalizeEmail(options.targetEmail);
  const now = new Date().toISOString();

  await setDocument(env, "subscription_customers", docIdFromEmail(targetEmail), {
    email: targetEmail,
    plan: "free",
    subscriptionStatus: "inactive",
    deactivatedAt: now,
    deactivatedByRole: options.actorRole,
    deactivatedByEmail: options.actorEmail,
    updatedAt: now,
  });

  const users = await queryByField(env, "users", "email", targetEmail).catch(() => []);
  for (const user of users) {
    const cleanedUser = stripDocumentMeta(user);
    await updateDocumentByName(env, user._documentName, {
      ...cleanedUser,
      email: targetEmail,
      plan: "free",
      subscriptionStatus: "inactive",
      subscriptionExpiresAt: "",
      deactivatedByRole: options.actorRole,
      deactivatedByEmail: options.actorEmail,
      updatedAt: now,
    });
  }

  await createDocument(env, "activation_logs", {
    userEmail: targetEmail,
    plan: "free",
    action: "deactivate",
    actorRole: options.actorRole,
    actorEmail: options.actorEmail,
    resellerId: options.resellerId || "",
    resellerEmail: options.resellerEmail || "",
    status: "inactive",
    createdAt: now,
  });
}

async function buildAdminSummary(env) {
  const [resellers, customers, logs, users] = await Promise.all([
    listCollection(env, "reseller_accounts").catch(() => []),
    listCollection(env, "subscription_customers").catch(() => []),
    listCollection(env, "activation_logs").catch(() => []),
    listCollection(env, "users").catch(() => []),
  ]);

  return {
    totals: {
      resellers: resellers.length,
      activeResellers: resellers.filter((item) => item.status === "active").length,
      blockedResellers: resellers.filter((item) => item.status === "blocked").length,
      customers: customers.length,
      activeCustomers: customers.filter((item) => item.subscriptionStatus === "active").length,
      inactiveCustomers: customers.filter((item) => item.subscriptionStatus !== "active").length,
      yearlyActivations: logs.filter((item) => item.action === "activate" && item.plan === "yearly").length,
      lifetimeActivations: logs.filter((item) => item.action === "activate" && item.plan === "lifetime").length,
      appUsers: users.length,
      paidUsers: users.filter((item) => item.plan && item.plan !== "free" && item.subscriptionStatus === "active").length,
      freeUsers: users.filter((item) => !item.plan || item.plan === "free" || item.subscriptionStatus !== "active").length,
    },
    resellers,
    customers,
    users,
    logs: logs.sort((a, b) => String(b.createdAt || "").localeCompare(String(a.createdAt || ""))),
  };
}

async function buildAdminUsersSummary(env) {
  const users = await listCollection(env, "users").catch(() => []);
  const sortedUsers = users.sort((a, b) =>
    String(a.email || "").localeCompare(String(b.email || ""))
  );
  return {
    totals: {
      appUsers: sortedUsers.length,
      paidUsers: sortedUsers.filter((item) => item.plan && item.plan !== "free" && item.subscriptionStatus === "active").length,
      freeUsers: sortedUsers.filter((item) => !item.plan || item.plan === "free" || item.subscriptionStatus !== "active").length,
    },
    users: sortedUsers,
  };
}

async function buildResellerSummary(env, session) {
  const reseller = await getResellerByEmail(env, session.email);
  const logs = (
    await queryByField(env, "activation_logs", "resellerEmail", normalizeEmail(session.email)).catch(() => [])
  ).sort((a, b) => String(b.createdAt || "").localeCompare(String(a.createdAt || "")));

  return {
    reseller,
    totals: {
      totalActions: logs.length,
      activated: logs.filter((item) => item.action === "activate").length,
      deactivated: logs.filter((item) => item.action === "deactivate").length,
      yearly: logs.filter((item) => item.action === "activate" && item.plan === "yearly").length,
      lifetime: logs.filter((item) => item.action === "activate" && item.plan === "lifetime").length,
    },
    logs,
  };
}

function renderShell({ title, heading, subheading, body, session }) {
  return `<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>${escapeHtml(title)}</title>
  <style>
    :root { --bg:#f4f7fb; --panel:#fff; --ink:#162033; --muted:#68778f; --primary:#134074; --primary2:#3f88c5; --accent:#f49d37; --danger:#d64545; --ok:#1f8f55; --border:#dbe4f0; --shadow:0 18px 45px rgba(18,32,51,.08); }
    *{box-sizing:border-box} body{margin:0;font-family:"Segoe UI",Tahoma,sans-serif;color:var(--ink);background:radial-gradient(circle at top left,rgba(63,136,197,.15),transparent 28%),radial-gradient(circle at top right,rgba(244,157,55,.14),transparent 22%),var(--bg)}
    .wrap{max-width:1280px;margin:0 auto;padding:24px}.hero{background:linear-gradient(135deg,var(--primary),var(--primary2));color:#fff;border-radius:28px;padding:28px;box-shadow:var(--shadow);margin-bottom:22px}.hero p{margin:8px 0 0;color:rgba(255,255,255,.82)}
    .topbar{display:flex;justify-content:space-between;gap:16px;align-items:center}.session-pill{padding:10px 14px;border-radius:999px;background:rgba(255,255,255,.14);font-size:14px}
    .grid{display:grid;gap:18px}.stats{grid-template-columns:repeat(auto-fit,minmax(180px,1fr));margin-bottom:22px}.layout{grid-template-columns:1.05fr 1.35fr;align-items:start}.stack{display:grid;gap:18px}
    .card{background:var(--panel);border:1px solid var(--border);border-radius:22px;padding:18px;box-shadow:var(--shadow)}.card h3{margin:0 0 14px;font-size:18px}.stat-value{font-size:30px;font-weight:700}.muted{color:var(--muted)}
    .form-grid{display:grid;gap:12px;grid-template-columns:repeat(auto-fit,minmax(180px,1fr))}label{display:block;font-size:13px;font-weight:600;margin-bottom:6px}
    input,select,button{width:100%;border-radius:14px;border:1px solid var(--border);padding:12px 14px;font:inherit}button{background:var(--primary);color:#fff;border:0;cursor:pointer;font-weight:700}
    button.secondary{background:#eef4fb;color:var(--primary);border:1px solid var(--border)} button.warn{background:var(--danger)}
    table{width:100%;border-collapse:collapse}th,td{text-align:left;padding:12px 10px;border-bottom:1px solid var(--border);font-size:14px;vertical-align:top}th{color:var(--muted);font-weight:700}
    .badge{display:inline-flex;align-items:center;padding:5px 10px;border-radius:999px;font-size:12px;font-weight:700}.badge.active{background:rgba(31,143,85,.14);color:var(--ok)}.badge.blocked,.badge.inactive{background:rgba(214,69,69,.12);color:var(--danger)}.badge.yearly{background:rgba(63,136,197,.12);color:var(--primary2)}.badge.lifetime{background:rgba(244,157,55,.18);color:#9a5b00}
    .notice{padding:12px 14px;border-radius:14px;background:#eef7ff;color:var(--primary);border:1px solid #d7e8fb;margin-bottom:12px;display:none}.landing-links{display:flex;gap:14px;flex-wrap:wrap;margin-top:18px}.landing-links a{text-decoration:none;color:#fff;background:rgba(255,255,255,.14);padding:12px 16px;border-radius:14px;font-weight:700}.actions{display:flex;gap:8px;flex-wrap:wrap}
    @media (max-width:980px){.layout{grid-template-columns:1fr}}
  </style>
</head>
<body><div class="wrap"><section class="hero"><div class="topbar"><div><h1 style="margin:0;">${escapeHtml(heading)}</h1><p>${escapeHtml(subheading)}</p></div>${session ? `<div class="session-pill">${escapeHtml(session.role)}: ${escapeHtml(session.email)}</div>` : ""}</div>${!session ? `<div class="landing-links"><a href="/admin">Admin Panel</a><a href="/reseller">Reseller Panel</a></div>` : ""}</section>${body}</div></body>
</html>`;
}

function sharedClientScript() {
  return `
    const notice = document.getElementById("notice");
    function showNotice(message, isError = false) { if (!notice) return; notice.style.display = "block"; notice.style.background = isError ? "#fff0f0" : "#eef7ff"; notice.style.borderColor = isError ? "#f1c5c5" : "#d7e8fb"; notice.style.color = isError ? "#b42318" : "#134074"; notice.textContent = message; }
    async function api(path, options = {}) { const response = await fetch(path, { credentials: "same-origin", headers: { "content-type": "application/json" }, ...options }); const data = await response.json(); if (!response.ok || data.ok === false) throw new Error(data.error || data.message || "Request failed"); return data; }
    function statCard(label, value) { return '<div class="card"><div class="muted">' + label + '</div><div class="stat-value">' + value + '</div></div>'; }
    function badge(value) { const normalized = String(value || "").toLowerCase(); return '<span class="badge ' + normalized + '">' + value + '</span>'; }
    function rowsTable(columns, rows) { if (!rows.length) return '<p class="muted">No data found.</p>'; return '<table><thead><tr>' + columns.map((c) => '<th>' + c.label + '</th>').join('') + '</tr></thead><tbody>' + rows.map((row) => '<tr>' + columns.map((c) => '<td>' + (c.render ? c.render(row) : (row[c.key] ?? "")) + '</td>').join('') + '</tr>').join('') + '</tbody></table>'; }
  `;
}

function loginClientScript(role) {
  return `
    document.getElementById("loginForm").addEventListener("submit", async (event) => {
      event.preventDefault();
      const form = new FormData(event.currentTarget);
      try {
        await api("/api/auth/login", { method: "POST", body: JSON.stringify({ role: "${role}", email: form.get("email"), password: form.get("password") || "" }) });
        location.reload();
      } catch (error) { showNotice(error.message, true); }
    });
  `;
}

function renderLandingPage() {
  return renderShell({
    title: "Reseller Panel Worker",
    heading: "Reseller Panel Worker",
    subheading: "Admin aur reseller dono ke liye plan activation dashboard.",
    session: null,
    body: `<div class="grid layout"><div class="card"><h3>Admin Panel</h3><p class="muted">Reseller add karo, block karo, user activation control karo, aur pura dashboard dekho.</p><a href="/admin"><button>Open Admin Panel</button></a></div><div class="card"><h3>Reseller Panel</h3><p class="muted">User email add karke yearly ya lifetime activate karo aur apni activation list dekho.</p><a href="/reseller"><button>Open Reseller Panel</button></a></div></div>`,
  });
}

function renderAdminPage(session) {
  const authedBody = `
    <div class="notice" id="notice"></div>
    <div class="grid stats" id="stats"></div>
    <div class="grid layout">
      <div class="stack">
        <div class="card"><h3>Add Reseller</h3><form id="addResellerForm" class="form-grid"><div><label>Name</label><input name="name" required /></div><div><label>Email</label><input name="email" type="email" required /></div><div><label>Status</label><select name="status"><option value="active">Active</option><option value="blocked">Blocked</option></select></div><div style="grid-column:1/-1;"><button type="submit">Create Reseller</button></div></form></div>
        <div class="card"><h3>Activate User</h3><form id="activateUserForm" class="form-grid"><div><label>User Email</label><input name="email" type="email" required /></div><div><label>Plan</label><select name="plan"><option value="yearly">Yearly</option><option value="lifetime">Lifetime</option></select></div><div><label>Reseller Email</label><input name="resellerEmail" type="email" /></div><div style="grid-column:1/-1;"><button type="submit">Activate Subscription</button></div></form></div>
        <div class="card"><h3>Deactivate User</h3><form id="deactivateUserForm" class="form-grid"><div><label>User Email</label><input name="email" type="email" required /></div><div style="align-self:end;"><button class="warn" type="submit">Deactivate User</button></div></form></div>
        <div class="card"><div class="actions"><a href="/admin/users" style="width:100%;text-decoration:none;"><button class="secondary" type="button">Open App Users Screen</button></a><button class="secondary" id="logoutBtn" type="button">Logout</button></div></div>
      </div>
      <div class="stack">
        <div class="card"><h3>Resellers</h3><div id="resellersTable"></div></div>
        <div class="card"><h3>Customers</h3><div id="customersTable"></div></div>
        <div class="card"><h3>Activation Logs</h3><div id="logsTable"></div></div>
      </div>
    </div>
    <script>${sharedClientScript()}${adminClientScript()}</script>`;

  const guestBody = `
    <div class="notice" id="notice"></div>
    <div class="grid" style="max-width:480px;margin:0 auto;"><div class="card"><h3>Admin Login</h3><form id="loginForm" class="form-grid"><div><label>Email</label><input name="email" type="email" required /></div><div><label>Password</label><input name="password" type="password" required /></div><div style="grid-column:1/-1;"><button type="submit">Login</button></div></form></div></div>
    <script>${sharedClientScript()}${loginClientScript("admin")}</script>`;

  return renderShell({
    title: "Admin Panel",
    heading: "Admin Dashboard",
    subheading: "Reseller control, user plan activation, status aur full analytics.",
    session,
    body: session ? authedBody : guestBody,
  });
}

function renderResellerPage(session) {
  const authedBody = `
    <div class="notice" id="notice"></div>
    <div class="grid stats" id="stats"></div>
    <div class="grid layout">
      <div class="stack">
        <div class="card"><h3>Activate User</h3><form id="activateForm" class="form-grid"><div><label>User Email</label><input name="email" type="email" required /></div><div><label>Plan</label><select name="plan"><option value="yearly">Yearly</option><option value="lifetime">Lifetime</option></select></div><div style="grid-column:1/-1;"><button type="submit">Activate</button></div></form></div>
        <div class="card"><h3>Deactivate User</h3><form id="deactivateForm" class="form-grid"><div><label>User Email</label><input name="email" type="email" required /></div><div style="align-self:end;"><button class="warn" type="submit">Deactivate</button></div></form></div>
        <div class="card"><h3>My Access</h3><div id="resellerMeta" class="muted"></div><div class="actions" style="margin-top:12px;"><button class="secondary" id="logoutBtn" type="button">Logout</button></div></div>
      </div>
      <div class="stack"><div class="card"><h3>My Activation List</h3><div id="logsTable"></div></div></div>
    </div>
    <script>${sharedClientScript()}${resellerClientScript()}</script>`;

  const guestBody = `
    <div class="notice" id="notice"></div>
    <div class="grid" style="max-width:480px;margin:0 auto;"><div class="card"><h3>Reseller Login</h3><form id="loginForm" class="form-grid"><div><label>Approved Email</label><input name="email" type="email" required /></div><div style="grid-column:1/-1;"><button type="submit">Login with Approved Email</button></div></form><p class="muted" style="margin:12px 0 0;">Admin ne jis reseller email ko active kiya hoga, wahi email se login hoga. Password nahi chahiye.</p></div></div>
    <script>${sharedClientScript()}${loginClientScript("reseller")}</script>`;

  return renderShell({
    title: "Reseller Panel",
    heading: "Reseller Dashboard",
    subheading: "Apne users activate karo aur apni activation list track karo.",
    session,
    body: session ? authedBody : guestBody,
  });
}

function renderAdminUsersPage(session) {
  const authedBody = `
    <div class="notice" id="notice"></div>
    <div class="grid stats" id="stats"></div>
    <div class="card">
      <div class="actions" style="margin-bottom:14px;">
        <a href="/admin" style="width:220px;text-decoration:none;"><button class="secondary" type="button">Back To Admin Dashboard</button></a>
        <button class="secondary" id="logoutBtn" type="button">Logout</button>
      </div>
      <h3>All App Users</h3>
      <p class="muted">Yahan app ke sab users free/paid badge aur current plan ke saath listview me dikh rahe hain.</p>
      <div id="usersList"></div>
    </div>
    <script>${sharedClientScript()}${adminUsersClientScript()}</script>`;

  const guestBody = `
    <div class="notice" id="notice"></div>
    <div class="grid" style="max-width:480px;margin:0 auto;"><div class="card"><h3>Admin Login</h3><form id="loginForm" class="form-grid"><div><label>Email</label><input name="email" type="email" required /></div><div><label>Password</label><input name="password" type="password" required /></div><div style="grid-column:1/-1;"><button type="submit">Login</button></div></form></div></div>
    <script>${sharedClientScript()}${loginClientScript("admin")}</script>`;

  return renderShell({
    title: "Admin Users",
    heading: "App Users Screen",
    subheading: "Free aur paid users ka alag badge aur plan ke saath full list view.",
    session,
    body: session ? authedBody : guestBody,
  });
}

function adminClientScript() {
  return `
    async function loadAdmin() {
      const data = await api("/api/admin/summary");
      document.getElementById("stats").innerHTML = [
        statCard("Resellers", data.totals.resellers),
        statCard("Active Resellers", data.totals.activeResellers),
        statCard("Blocked Resellers", data.totals.blockedResellers),
        statCard("Customers", data.totals.customers),
        statCard("Active Customers", data.totals.activeCustomers),
        statCard("Inactive Customers", data.totals.inactiveCustomers),
        statCard("Yearly", data.totals.yearlyActivations),
        statCard("Lifetime", data.totals.lifetimeActivations),
        statCard("App Users", data.totals.appUsers),
      ].join("");

      document.getElementById("resellersTable").innerHTML = rowsTable([
        { label: "Name", key: "name" },
        { label: "Email", key: "email" },
        { label: "Status", render: (row) => badge(row.status || "blocked") },
        { label: "Actions", render: (row) => '<div class="actions"><button onclick="toggleResellerStatus(\\'' + row._documentId + '\\', \\'active\\')">Active</button><button class="warn" onclick="toggleResellerStatus(\\'' + row._documentId + '\\', \\'blocked\\')">Block</button><button class="warn" onclick="deleteReseller(\\'' + row._documentId + '\\', \\'' + (row.email || "") + '\\')">Delete</button></div>' },
      ], data.resellers);

      document.getElementById("customersTable").innerHTML = rowsTable([
        { label: "Email", key: "email" },
        { label: "Plan", render: (row) => badge(row.plan || "free") },
        { label: "Status", render: (row) => badge(row.subscriptionStatus || "inactive") },
        { label: "Expires", key: "expiresAt" },
        { label: "Activated By", key: "activatedByEmail" },
      ], data.customers);

      document.getElementById("logsTable").innerHTML = rowsTable([
        { label: "User", key: "userEmail" },
        { label: "Action", key: "action" },
        { label: "Plan", render: (row) => badge(row.plan || "free") },
        { label: "Actor", key: "actorEmail" },
        { label: "Reseller", key: "resellerEmail" },
        { label: "At", key: "createdAt" },
      ], data.logs);
    }

    async function toggleResellerStatus(id, status) {
      try {
        await api("/api/admin/resellers/" + id, {
          method: "PATCH",
          body: JSON.stringify({ status }),
        });
        showNotice("Reseller updated successfully.");
        await loadAdmin();
      } catch (error) {
        showNotice(error.message, true);
      }
    }

    async function deleteReseller(id, email) {
      const confirmed = confirm("Delete reseller " + email + "?");
      if (!confirmed) return;
      try {
        await api("/api/admin/resellers/" + id, {
          method: "DELETE",
        });
        showNotice("Reseller deleted successfully.");
        await loadAdmin();
      } catch (error) {
        showNotice(error.message, true);
      }
    }

    document.getElementById("addResellerForm").addEventListener("submit", async (event) => {
      event.preventDefault();
      const formEl = event.currentTarget;
      const form = new FormData(formEl);
      try {
        await api("/api/admin/resellers", {
          method: "POST",
          body: JSON.stringify(Object.fromEntries(form.entries())),
        });
        formEl.reset();
        showNotice("Reseller created.");
        await loadAdmin();
      } catch (error) {
        showNotice(error.message, true);
      }
    });

    document.getElementById("activateUserForm").addEventListener("submit", async (event) => {
      event.preventDefault();
      const formEl = event.currentTarget;
      const form = new FormData(formEl);
      try {
        await api("/api/admin/users/activate", {
          method: "POST",
          body: JSON.stringify({
            email: form.get("email"),
            plan: form.get("plan"),
            resellerEmail: form.get("resellerEmail"),
          }),
        });
        formEl.reset();
        showNotice("User activated.");
        await loadAdmin();
      } catch (error) {
        showNotice(error.message, true);
      }
    });

    document.getElementById("deactivateUserForm").addEventListener("submit", async (event) => {
      event.preventDefault();
      const formEl = event.currentTarget;
      const form = new FormData(formEl);
      try {
        await api("/api/admin/users/deactivate", {
          method: "POST",
          body: JSON.stringify({ email: form.get("email") }),
        });
        formEl.reset();
        showNotice("User deactivated.");
        await loadAdmin();
      } catch (error) {
        showNotice(error.message, true);
      }
    });

    document.getElementById("logoutBtn").addEventListener("click", async () => {
      await api("/api/auth/logout", { method: "POST" });
      location.reload();
    });

    window.toggleResellerStatus = toggleResellerStatus;
    window.deleteReseller = deleteReseller;
    loadAdmin().catch((error) => showNotice(error.message, true));
  `;
}

function adminUsersClientScript() {
  return `
    async function loadUsers() {
      const data = await api("/api/admin/users");
      document.getElementById("stats").innerHTML = [
        statCard("App Users", data.totals.appUsers),
        statCard("Paid Users", data.totals.paidUsers),
        statCard("Free Users", data.totals.freeUsers),
      ].join("");

      document.getElementById("usersList").innerHTML = rowsTable([
        { label: "Name", render: (row) => row.name || "-" },
        { label: "Email", key: "email" },
        { label: "User Type", render: (row) => badge(row.plan && row.plan !== "free" && row.subscriptionStatus === "active" ? "paid" : "free") },
        { label: "Plan", render: (row) => badge(row.plan || "free") },
        { label: "Status", render: (row) => badge(row.subscriptionStatus || "inactive") },
        { label: "Messages", render: (row) => row.totalMessagesSent ?? 0 },
      ], data.users);
    }

    document.getElementById("logoutBtn").addEventListener("click", async () => {
      await api("/api/auth/logout", { method: "POST" });
      location.reload();
    });

    loadUsers().catch((error) => showNotice(error.message, true));
  `;
}

function resellerClientScript() {
  return `
    async function loadReseller() {
      const data = await api("/api/reseller/summary");
      document.getElementById("stats").innerHTML = [
        statCard("Total Actions", data.totals.totalActions),
        statCard("Activated", data.totals.activated),
        statCard("Deactivated", data.totals.deactivated),
        statCard("Yearly", data.totals.yearly),
        statCard("Lifetime", data.totals.lifetime),
      ].join("");

      document.getElementById("resellerMeta").innerHTML =
        '<strong>Name:</strong> ' + (data.reseller?.name || "") + '<br>' +
        '<strong>Email:</strong> ' + (data.reseller?.email || "") + '<br>' +
        '<strong>Status:</strong> ' + badge(data.reseller?.status || "blocked");

      document.getElementById("logsTable").innerHTML = rowsTable([
        { label: "User", key: "userEmail" },
        { label: "Action", key: "action" },
        { label: "Plan", render: (row) => badge(row.plan || "free") },
        { label: "Status", render: (row) => badge(row.status || "inactive") },
        { label: "At", key: "createdAt" },
      ], data.logs);
    }

    document.getElementById("activateForm").addEventListener("submit", async (event) => {
      event.preventDefault();
      const formEl = event.currentTarget;
      const form = new FormData(formEl);
      try {
        await api("/api/reseller/users/activate", {
          method: "POST",
          body: JSON.stringify({ email: form.get("email"), plan: form.get("plan") }),
        });
        formEl.reset();
        showNotice("User activated from reseller panel.");
        await loadReseller();
      } catch (error) {
        showNotice(error.message, true);
      }
    });

    document.getElementById("deactivateForm").addEventListener("submit", async (event) => {
      event.preventDefault();
      const formEl = event.currentTarget;
      const form = new FormData(formEl);
      try {
        await api("/api/reseller/users/deactivate", {
          method: "POST",
          body: JSON.stringify({ email: form.get("email") }),
        });
        formEl.reset();
        showNotice("User deactivated from reseller panel.");
        await loadReseller();
      } catch (error) {
        showNotice(error.message, true);
      }
    });

    document.getElementById("logoutBtn").addEventListener("click", async () => {
      await api("/api/auth/logout", { method: "POST" });
      location.reload();
    });

    loadReseller().catch((error) => showNotice(error.message, true));
  `;
}

async function handleLogin(request, env) {
  const body = await readBody(request);
  const role = String(body.role || "");
  const email = normalizeEmail(body.email);
  const password = String(body.password || "");

  if (!email) {
    return json({ ok: false, error: "Email is required." }, { status: 400 });
  }

  if (role === "admin") {
    if (!password) {
      return json({ ok: false, error: "Password is required." }, { status: 400 });
    }
    if (email !== normalizeEmail(env.ADMIN_EMAIL) || password !== env.ADMIN_PASSWORD) {
      return json({ ok: false, error: "Invalid admin credentials." }, { status: 401 });
    }
  } else if (role === "reseller") {
    const reseller = await getResellerByEmail(env, email);
    if (!reseller) {
      return json({ ok: false, error: "Reseller account not found." }, { status: 404 });
    }
    if (reseller.status !== "active") {
      return json({ ok: false, error: "Reseller access is blocked." }, { status: 403 });
    }
  } else {
    return json({ ok: false, error: "Invalid role." }, { status: 400 });
  }

  const token = await signSession(env, {
    role,
    email,
    exp: Date.now() + 7 * 24 * 60 * 60 * 1000,
  });

  return json(
    { ok: true, role, email },
    { headers: { "set-cookie": createSessionCookie(env, token) } }
  );
}

export default {
  async fetch(request, env) {
    try {
      const url = new URL(request.url);
      const session = await getSession(request, env);

      if (!env.FIREBASE_PRIVATE_KEY || !env.ADMIN_PASSWORD || !env.SESSION_SECRET) {
        return html(
          renderShell({
            title: "Setup Required",
            heading: "Setup Required",
            subheading: "Worker deploy ho gaya hai, lekin secrets missing hain.",
            session: null,
            body: `<div class="card"><h3>Missing Secrets</h3><p class="muted">Set <code>FIREBASE_PRIVATE_KEY</code>, <code>ADMIN_PASSWORD</code>, aur <code>SESSION_SECRET</code> using Wrangler secrets.</p></div>`,
          }),
          { status: 500 }
        );
      }

      if (request.method === "GET" && url.pathname === "/") {
        return html(renderLandingPage());
      }
      if (request.method === "GET" && url.pathname === "/admin") {
        return html(renderAdminPage(session && session.role === "admin" ? session : null));
      }
      if (request.method === "GET" && url.pathname === "/admin/users") {
        return html(renderAdminUsersPage(session && session.role === "admin" ? session : null));
      }
      if (request.method === "GET" && url.pathname === "/reseller") {
        return html(renderResellerPage(session && session.role === "reseller" ? session : null));
      }

      if (request.method === "POST" && url.pathname === "/api/auth/login") {
        return handleLogin(request, env);
      }
      if (request.method === "POST" && url.pathname === "/api/auth/logout") {
        return json({ ok: true }, { headers: { "set-cookie": clearSessionCookie(env) } });
      }
      if (request.method === "GET" && url.pathname === "/api/me") {
        return json({ ok: true, session });
      }

      if (request.method === "GET" && url.pathname === "/api/admin/summary") {
        await requireSession(request, env, "admin");
        return json({ ok: true, ...(await buildAdminSummary(env)) });
      }

      if (request.method === "GET" && url.pathname === "/api/admin/users") {
        await requireSession(request, env, "admin");
        return json({ ok: true, ...(await buildAdminUsersSummary(env)) });
      }

      if (request.method === "POST" && url.pathname === "/api/admin/resellers") {
        await requireSession(request, env, "admin");
        const body = await readBody(request);
        const email = normalizeEmail(body.email);
        if (!email || !body.name) {
          return json({ ok: false, error: "Name and email are required." }, { status: 400 });
        }
        const existing = await getResellerByEmail(env, email);
        const now = new Date().toISOString();
        await setDocument(env, "reseller_accounts", docIdFromEmail(email), {
          email,
          name: String(body.name),
          status: body.status === "blocked" ? "blocked" : "active",
          passwordHash: existing?.passwordHash || "",
          createdAt: existing?.createdAt || now,
          updatedAt: now,
        });
        return json({ ok: true });
      }

      if (request.method === "PATCH" && url.pathname.startsWith("/api/admin/resellers/")) {
        await requireSession(request, env, "admin");
        const resellerId = url.pathname.split("/").pop();
        const body = await readBody(request);
        const resellers = await listCollection(env, "reseller_accounts");
        const reseller = resellers.find((item) => item._documentId === resellerId);
        if (!reseller) {
          return json({ ok: false, error: "Reseller not found." }, { status: 404 });
        }
        const cleanedReseller = stripDocumentMeta(reseller);
        await setDocument(env, "reseller_accounts", resellerId, {
          ...cleanedReseller,
          status: body.status === "blocked" ? "blocked" : body.status === "active" ? "active" : reseller.status,
          passwordHash: reseller.passwordHash || "",
          updatedAt: new Date().toISOString(),
        });
        return json({ ok: true });
      }

      if (request.method === "DELETE" && url.pathname.startsWith("/api/admin/resellers/")) {
        await requireSession(request, env, "admin");
        const resellerId = url.pathname.split("/").pop();
        const resellers = await listCollection(env, "reseller_accounts");
        const reseller = resellers.find((item) => item._documentId === resellerId);
        if (!reseller?._documentName) {
          return json({ ok: false, error: "Reseller not found." }, { status: 404 });
        }
        await deleteDocumentByName(env, reseller._documentName);
        return json({ ok: true });
      }

      if (request.method === "POST" && url.pathname === "/api/admin/users/activate") {
        const adminSession = await requireSession(request, env, "admin");
        const body = await readBody(request);
        const resellerEmail = normalizeEmail(body.resellerEmail);
        const reseller = resellerEmail ? await getResellerByEmail(env, resellerEmail) : null;
        if (resellerEmail && !reseller) {
          return json({ ok: false, error: "Reseller email not found." }, { status: 404 });
        }
        return json({
          ok: true,
          record: await activateSubscription(env, {
            targetEmail: body.email,
            plan: body.plan,
            actorRole: "admin",
            actorEmail: adminSession.email,
            resellerId: reseller?._documentId || "",
            resellerEmail,
          }),
        });
      }

      if (request.method === "POST" && url.pathname === "/api/admin/users/deactivate") {
        const adminSession = await requireSession(request, env, "admin");
        const body = await readBody(request);
        await deactivateSubscription(env, {
          targetEmail: body.email,
          actorRole: "admin",
          actorEmail: adminSession.email,
        });
        return json({ ok: true });
      }

      if (request.method === "GET" && url.pathname === "/api/reseller/summary") {
        const resellerSession = await requireSession(request, env, "reseller");
        const reseller = await getResellerByEmail(env, resellerSession.email);
        if (!reseller || reseller.status !== "active") {
          return json({ ok: false, error: "Reseller access is blocked." }, { status: 403 });
        }
        return json({ ok: true, ...(await buildResellerSummary(env, resellerSession)) });
      }

      if (request.method === "POST" && url.pathname === "/api/reseller/users/activate") {
        const resellerSession = await requireSession(request, env, "reseller");
        const reseller = await getResellerByEmail(env, resellerSession.email);
        if (!reseller || reseller.status !== "active") {
          return json({ ok: false, error: "Reseller access is blocked." }, { status: 403 });
        }
        const body = await readBody(request);
        return json({
          ok: true,
          record: await activateSubscription(env, {
            targetEmail: body.email,
            plan: body.plan,
            actorRole: "reseller",
            actorEmail: resellerSession.email,
            resellerId: reseller._documentId,
            resellerEmail: reseller.email,
          }),
        });
      }

      if (request.method === "POST" && url.pathname === "/api/reseller/users/deactivate") {
        const resellerSession = await requireSession(request, env, "reseller");
        const reseller = await getResellerByEmail(env, resellerSession.email);
        if (!reseller || reseller.status !== "active") {
          return json({ ok: false, error: "Reseller access is blocked." }, { status: 403 });
        }
        const body = await readBody(request);
        await deactivateSubscription(env, {
          targetEmail: body.email,
          actorRole: "reseller",
          actorEmail: resellerSession.email,
          resellerId: reseller._documentId,
          resellerEmail: reseller.email,
        });
        return json({ ok: true });
      }

      return json({ ok: false, error: "Not found" }, { status: 404 });
    } catch (error) {
      const unauthorized = String(error.message || "").includes("Unauthorized");
      return json(
        {
          ok: false,
          error: unauthorized ? "Unauthorized" : "Worker request failed.",
          details: String(error.message || error),
        },
        { status: unauthorized ? 401 : 500 }
      );
    }
  },
};

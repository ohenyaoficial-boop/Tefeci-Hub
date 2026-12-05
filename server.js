"use strict";

const express = require("express");
const fs = require("fs");
const path = require("path");
const crypto = require("crypto");

const app = express();
app.set("trust proxy", 1);
app.use(express.json({ limit: "16kb" }));

const PORT = Number(process.env.PORT || 3000);
const DATA_DIR = process.env.DATA_DIR || path.join(__dirname, "data");
const DB_FILE = path.join(DATA_DIR, "key-system.json");
const API_TOKEN = process.env.LOOTLABS_API_TOKEN;
const PUBLIC_BASE_URL = (process.env.PUBLIC_BASE_URL || "").replace(/\/$/, "");
const TIER_ID = Number(process.env.LOOTLABS_TIER_ID || 1);
const TASK_COUNT = Number(process.env.LOOTLABS_TASK_COUNT || 1);
const THEME = Number(process.env.LOOTLABS_THEME || 1);
const ACCESS_MS = 24 * 60 * 60 * 1000;
const PENDING_MS = 2 * 60 * 60 * 1000;

if (!API_TOKEN) console.warn("[CONFIG] LOOTLABS_API_TOKEN is missing.");
if (!PUBLIC_BASE_URL) console.warn("[CONFIG] PUBLIC_BASE_URL is missing.");

fs.mkdirSync(DATA_DIR, { recursive: true });

function loadDb() {
  try {
    const parsed = JSON.parse(fs.readFileSync(DB_FILE, "utf8"));
    return {
      sessions: parsed.sessions || {},
      pending: parsed.pending || {},
      entitlements: parsed.entitlements || {},
      usedPostbacks: parsed.usedPostbacks || {}
    };
  } catch {
    return { sessions: {}, pending: {}, entitlements: {}, usedPostbacks: {} };
  }
}

let db = loadDb();
const startAttempts = new Map();

function allowStart(ip) {
  const now = Date.now();
  const key = String(ip || "unknown");
  let entry = startAttempts.get(key);
  if (!entry || now - entry.startedAt >= 60_000) {
    entry = { startedAt: now, count: 0 };
    startAttempts.set(key, entry);
  }
  if (entry.count >= 8) return false;
  entry.count += 1;
  return true;
}

function saveDb() {
  const temp = DB_FILE + ".tmp";
  fs.writeFileSync(temp, JSON.stringify(db), { mode: 0o600 });
  fs.renameSync(temp, DB_FILE);
}
function randomToken(bytes = 32) {
  return crypto.randomBytes(bytes).toString("hex");
}
function hash(value) {
  return crypto.createHash("sha256").update(String(value)).digest("hex");
}
function validUserId(value) {
  return /^\d{1,20}$/.test(String(value || ""));
}
function getClientIp(req) {
  return String(req.ip || req.socket.remoteAddress || "").replace(/^::ffff:/, "");
}
function authSession(req, userId) {
  const token = req.get("x-session-token") || "";
  const session = db.sessions[String(userId)];
  return !!(session && token && hash(token) === session.tokenHash);
}
function cleanExpired() {
  const now = Date.now();
  for (const [id, item] of Object.entries(db.pending)) {
    if (item.createdAt + PENDING_MS < now) delete db.pending[id];
  }
  for (const [id, expiry] of Object.entries(db.entitlements)) {
    if (expiry <= now) delete db.entitlements[id];
  }
  for (const [id, item] of Object.entries(db.usedPostbacks)) {
    if (item.usedAt + 7 * 24 * 60 * 60 * 1000 < now) delete db.usedPostbacks[id];
  }
}

app.get("/", (_req, res) => {
  res.type("text").send("TEFECI HUB LootLabs Key API is online.");
});
app.get("/health", (_req, res) => {
  res.json({ ok: true, service: "tefeci-lootlabs", time: Date.now() });
});

/*
 * Client creates a stable device ID once and stores the returned session token.
 * The token is required for every later status check. Do not expose the LootLabs
 * API token in the client script.
 */
app.post("/api/key/start", async (req, res) => {
  try {
    cleanExpired();
    if (!API_TOKEN || !PUBLIC_BASE_URL) {
      return res.status(503).json({ ok: false, error: "Backend is not configured." });
    }

    const userId = String(req.body && req.body.userId || "");
    const deviceId = String(req.body && req.body.deviceId || "");
    if (!allowStart(getClientIp(req))) {
      return res.status(429).json({ ok: false, error: "Too many key requests. Please wait one minute." });
    }
    if (!validUserId(userId) || !/^[a-zA-Z0-9_-]{12,100}$/.test(deviceId)) {
      return res.status(400).json({ ok: false, error: "Invalid user or device ID." });
    }

    const suppliedToken = req.get("x-session-token") || "";
    let session = db.sessions[userId];
    let sessionToken = suppliedToken;

    if (session && hash(deviceId) !== session.deviceHash) {
      return res.status(403).json({ ok: false, error: "This Roblox account is already paired with another local device." });
    }
    if (session && suppliedToken && hash(suppliedToken) === session.tokenHash) {
      // Keep the existing authenticated session.
    } else {
      // Re-issue a lost session token only to the same stored device ID.
      sessionToken = randomToken(32);
      session = {
        tokenHash: hash(sessionToken),
        deviceHash: hash(deviceId),
        createdAt: Date.now()
      };
      db.sessions[userId] = session;
    }

    const activeUntil = db.entitlements[userId] || 0;
    if (activeUntil > Date.now()) {
      saveDb();
      return res.json({
        ok: true,
        active: true,
        expiresAt: activeUntil,
        sessionToken
      });
    }

    const clickId = randomToken(24);
    const destination = PUBLIC_BASE_URL + "/complete";
    const payload = {
      title: "TEFECI HUB - 24H Access",
      url: destination,
      tier_id: TIER_ID,
      number_of_tasks: TASK_COUNT,
      theme: THEME
    };

    const apiResponse = await fetch("https://creators.lootlabs.gg/api/public/content_locker", {
      method: "POST",
      headers: {
        "Authorization": "Bearer " + API_TOKEN,
        "Content-Type": "application/json"
      },
      body: JSON.stringify(payload),
      signal: AbortSignal.timeout(12_000)
    });

    const data = await apiResponse.json().catch(() => ({}));
    const lootUrl = data && data.message && data.message.loot_url;
    if (!apiResponse.ok || data.type === "error" || typeof lootUrl !== "string") {
      console.error("[LootLabs] Link creation failed:", apiResponse.status, data);
      return res.status(502).json({ ok: false, error: "LootLabs link could not be created." });
    }

    db.pending[clickId] = {
      userId,
      sessionHash: session.tokenHash,
      expectedIp: getClientIp(req),
      createdAt: Date.now()
    };
    saveDb();

    const separator = lootUrl.includes("?") ? "&" : "?";
    return res.json({
      ok: true,
      active: false,
      lootUrl: lootUrl + separator + "puid=" + encodeURIComponent(clickId),
      sessionToken,
      expiresIn: PENDING_MS
    });
  } catch (error) {
    console.error("[/api/key/start]", error);
    return res.status(500).json({ ok: false, error: "Internal server error." });
  }
});

app.get("/api/key/status", (req, res) => {
  cleanExpired();
  const userId = String(req.query.userId || "");
  if (!validUserId(userId)) return res.status(400).json({ ok: false, error: "Invalid user ID." });
  if (!authSession(req, userId)) return res.status(401).json({ ok: false, error: "Session is not valid. Press Get Key again." });

  const expiresAt = db.entitlements[userId] || 0;
  const active = expiresAt > Date.now();
  return res.json({
    ok: true,
    active,
    expiresAt: active ? expiresAt : 0,
    remainingMs: active ? expiresAt - Date.now() : 0
  });
});

/*
 * Configure this exact route in LootLabs Advanced -> Postback:
 * https://YOUR-DOMAIN/api/lootlabs/postback?click_id={CLICK_ID}&ip={IP}&unique_id={UNIQUE_ID}
 */
app.get("/api/lootlabs/postback", (req, res) => {
  cleanExpired();
  const clickId = String(req.query.click_id || "");
  const reportedIp = String(req.query.ip || "").replace(/^::ffff:/, "");
  const uniqueId = String(req.query.unique_id || "");

  if (!/^[a-f0-9]{48}$/i.test(clickId) || !reportedIp || uniqueId.length < 1 || uniqueId.length > 255) {
    return res.status(400).type("text").send("invalid parameters");
  }
  if (db.usedPostbacks[uniqueId]) {
    return res.status(200).type("text").send("already processed");
  }

  const pending = db.pending[clickId];
  if (!pending || pending.createdAt + PENDING_MS < Date.now()) {
    return res.status(404).type("text").send("unknown or expired click");
  }
  if (pending.expectedIp && pending.expectedIp !== reportedIp) {
    console.warn("[Postback] IP mismatch for click:", clickId);
    return res.status(403).type("text").send("IP mismatch");
  }

  db.entitlements[pending.userId] = Date.now() + ACCESS_MS;
  db.usedPostbacks[uniqueId] = { usedAt: Date.now(), userId: pending.userId };
  delete db.pending[clickId];
  saveDb();

  console.log("[Postback] 24-hour access granted for user", pending.userId);
  return res.status(200).type("text").send("ok");
});

app.get("/complete", (_req, res) => {
  res.type("html").send(`<!doctype html><html><head><meta name="viewport" content="width=device-width,initial-scale=1"><title>TEFECI HUB</title><style>body{margin:0;background:#090b12;color:#f5f7ff;font:16px Arial;display:grid;min-height:100vh;place-items:center}.card{max-width:420px;margin:20px;padding:28px;border:1px solid #252b3a;border-radius:18px;background:#111522;text-align:center}h2{color:#65a8ff}p{line-height:1.6;color:#b8c0d4}</style></head><body><main class="card"><h2>TEFECI HUB</h2><p>Görev tamamlandıysa Roblox'a dön ve WindUI ekranında Verify düğmesine bas.</p><p>24 saatlik erişim sunucu tarafından kontrol edilir.</p></main></body></html>`);
});

app.listen(PORT, () => console.log("TEFECI HUB API listening on", PORT));

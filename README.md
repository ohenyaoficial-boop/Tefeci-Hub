# TEFECI HUB — LootLabs + WindUI Key System

This repository contains a WindUI key-system loader and a Node.js backend that grants **24 hours of access** after a verified LootLabs postback.

## Files

- `KeySystemUi.lua.txt` — Roblox executor loader using the official WindUI custom-service API.
- `SecretCode.lua.txt` — optional guard to place at the top of the protected main payload.
- `server.js` — Railway backend and LootLabs postback receiver.
- `.env.example` — required Railway environment variables.

## 1. Deploy the backend to Railway

1. Create a Railway project from this repository.
2. Set the start command to `npm start` (or let Railway detect package.json).
3. Add a Railway Volume mounted at `/data`. This is required so session and access data survive restarts/redeploys.
4. Add these Railway Variables:

| Variable | Value |
|---|---|
| `LOOTLABS_API_TOKEN` | Your LootLabs API token |
| `PUBLIC_BASE_URL` | Your public Railway HTTPS domain, without trailing slash |
| `DATA_DIR` | `/data` |
| `LOOTLABS_TIER_ID` | LootLabs tier (default 1) |
| `LOOTLABS_TASK_COUNT` | Number of tasks (default 1) |
| `LOOTLABS_THEME` | LootLabs theme (default 1) |

Never put `LOOTLABS_API_TOKEN` in the Lua file or publish it in a client script.

## 2. Configure LootLabs postback

In LootLabs Advanced settings, enable Postback and set:

```text
https://YOUR-RAILWAY-DOMAIN/api/lootlabs/postback?click_id={CLICK_ID}&ip={IP}&unique_id={UNIQUE_ID}
```

Keep all three placeholders exactly as shown. LootLabs returns the link's `puid` as `click_id`; the backend checks the click, IP and unique postback ID before granting access.

## 3. Configure the Lua loader

Open `KeySystemUi.lua.txt` and replace:

- `https://YOUR-RAILWAY-DOMAIN` with your Railway domain.
- `https://YOUR-RAW-MAIN-SCRIPT-URL` with the raw URL of your actual TEFECI HUB main script.

Players press **Get Key**, complete LootLabs tasks, then press **Verify**. The backend grants access for 24 hours after the valid postback.

## 4. Important notes

- The backend stores data in a JSON database under `DATA_DIR`; use a persistent Railway Volume mounted at `/data`.
- IP matching is enabled. A VPN or network change between opening the key link and completing the task can cause an IP mismatch.
- This is a client-executor key gate, not server-side Roblox game security. A determined client can modify local scripts; keep sensitive game authority on your own Roblox server.
- The current repository did not contain the actual TEFECI HUB main payload URL. Configure it in the loader before distributing the script.

## API

- `GET /health` — backend health check.
- `POST /api/key/start` — creates a LootLabs link and session.
- `GET /api/key/status?userId=ROBLOX_USER_ID` — checks 24-hour entitlement (requires `x-session-token`).
- `GET /api/lootlabs/postback?click_id=...&ip=...&unique_id=...` — LootLabs callback.

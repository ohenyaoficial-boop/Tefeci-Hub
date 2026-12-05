# TEFECI HUB — LootLabs + WindUI Key System

WindUI key gate with **18 languages**, API-fetched country flags, and a Node.js backend that grants **24 hours of access** after a verified LootLabs postback.

## Files

- `KeySystemUi.lua` — Roblox executor loader and multilingual WindUI key screen.
- `SecretCode.lua` — optional guard to place at the top of the protected main payload.
- `server.js` — Railway backend and LootLabs postback receiver.
- `cloudflare/worker.js` — TEFECI HUB public landing website, deployed on Cloudflare Workers.
- `.env.example` — required Railway environment variables.

## Languages

Turkish, English, German, French, Spanish, Portuguese, Russian, Arabic, Chinese, Japanese, Korean, Italian, Polish, Dutch, Indonesian, Hindi, Vietnamese, and Thai.

The selected language is saved locally. The script detects the Roblox locale on first launch, then allows manual selection from the language dropdown.

## Flag API

The loader requests country flag metadata from the REST Countries API:

```text
https://restcountries.com/v3.1/alpha?codes=tr,us,de,fr,es,br,ru,sa,cn,jp,kr,it,pl,nl,id,in,vn,th&fields=cca2,flags
```

The returned PNG flag URLs are used as the WindUI window icon when the language changes. If the API is unavailable, the loader falls back to FlagCDN URLs.

## Public website

The landing website is deployed on Cloudflare Workers:

- https://tefeci-hub-site.adanalironaldo131.workers.dev
- Health endpoint: https://tefeci-hub-site.adanalironaldo131.workers.dev/health

The website includes a responsive TEFECI HUB landing page, 18-language selector with immediate switching and saved preference, country flag images fetched from REST Countries API (FlagCDN fallback), feature overview, setup steps, and FAQ. It is separate from the key API so the LootLabs secret remains server-side.

## 1. Deploy the backend to Railway

1. Create a Railway project from this repository.
2. Set the start command to `npm start`.
3. Add a Railway Volume mounted at `/data` so access/session data survives restarts.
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

Open `KeySystemUi.lua` and replace:

- `https://YOUR-RAILWAY-DOMAIN` with your Railway domain.
- `https://YOUR-RAW-MAIN-SCRIPT-URL` with the raw URL of your actual TEFECI HUB main script.

The key screen provides **GET KEY**, **VERIFY ACCESS**, a saved language selector, and 24-hour status. The selected language is persisted locally.

## 4. Important notes

- The backend stores data in a JSON database under `DATA_DIR`; use a persistent Railway Volume mounted at `/data`.
- IP matching is enabled. A VPN or network change between opening the key link and completing the task can cause an IP mismatch.
- This is a client-executor key gate, not server-side Roblox game security. A determined client can modify local scripts; keep sensitive game authority on your own Roblox server.
- The current repository did not contain the actual TEFECI HUB main payload URL. Configure it in the loader before distributing the script.
- The Cloudflare landing page is live, but the Railway key API still requires your LootLabs API token and public Railway domain before real key generation can work.
- Key creation is throttled to 8 attempts per IP per minute; LootLabs requests have a 12-second timeout.

## API

- `GET /health` — backend health check.
- `POST /api/key/start` — creates a LootLabs link and session.
- `GET /api/key/status?userId=ROBLOX_USER_ID` — checks 24-hour entitlement (requires `x-session-token`).
- `GET /api/lootlabs/postback?click_id=...&ip=...&unique_id=...` — LootLabs callback.

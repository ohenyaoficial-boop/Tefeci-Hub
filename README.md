# TEFECI HUB — Cloudflare + LootLabs + WindUI

TEFECI HUB uses **Cloudflare Workers + D1** for the public website, key API, persistent sessions, 24-hour entitlements, rate limiting, and LootLabs postbacks. There is no Railway or separate Node.js server.

## Live Cloudflare deployment

- Website and API: https://tefeci-hub-site.adanalironaldo131.workers.dev
- Health check: https://tefeci-hub-site.adanalironaldo131.workers.dev/health
- LootLabs postback: https://tefeci-hub-site.adanalironaldo131.workers.dev/api/lootlabs/postback

The Worker uses the Cloudflare D1 database `tefeci-hub-db` (EU jurisdiction, primary region EEUR). Its binding name is `DB`.

## Files

- `HUB/main.lua` — public HUB bootstrap loader.
- `HUB/KeySystemUi.lua` — 18-language WindUI key interface.
- `HUB/SecretCode.lua` — optional client-side guard for the protected main payload.
- `GAMES/<GameName>/main.lua` — independent game-specific scripts; this folder is a sibling of `HUB`, never nested inside it.
- `cloudflare/worker.js` — complete Cloudflare website + key API + LootLabs postback handler.
- `cloudflare/migrations/0001_key_system.sql` — D1 schema.
- `README.md` — deployment and configuration guide.

## Supported languages

Turkish, English, German, French, Spanish, Portuguese, Russian, Arabic, Chinese, Japanese, Korean, Italian, Polish, Dutch, Indonesian, Hindi, Vietnamese, and Thai.

The loader detects Roblox locale on first launch, saves manual language selection, and updates the WindUI language immediately. Country flags are fetched from REST Countries, with a FlagCDN fallback.

## Cloudflare setup

### 1. D1 database

The production database is already created and the schema is applied:

- Database: `tefeci-hub-db`
- Binding: `DB`
- Tables: `sessions`, `pending`, `entitlements`, `used_postbacks`, `rate_limits`

The database stores only hashed session/device tokens and key-system state. Access expires 24 hours after a valid LootLabs postback.

### 2. Add the LootLabs API token as a Worker Secret

In Cloudflare Dashboard:

1. Open **Workers & Pages**.
2. Select **tefeci-hub-site**.
3. Open **Settings → Variables and Secrets**.
4. Add or replace the secret named `LOOTLABS_API_TOKEN` with your real LootLabs API token.
5. Save and deploy the updated Worker version if the dashboard requests it.

A placeholder secret binding currently exists so the Worker can be deployed. **It is not a valid LootLabs token.** Replace it before expecting key links to generate.

Optional Worker variables:
- `LOOTLABS_TIER_ID` — default `1`
- `LOOTLABS_TASK_COUNT` — default `1`
- `LOOTLABS_THEME` — default `1`\n- `BLOCKED_ASNS` — optional comma-separated ASN deny-list for verified abusive hosting/VPN networks; empty by default.

### 3. Configure LootLabs postback

In LootLabs Advanced settings, enable Postback and paste this exact URL:

```text
https://tefeci-hub-site.adanalironaldo131.workers.dev/api/lootlabs/postback?click_id={CLICK_ID}&ip={IP}&unique_id={UNIQUE_ID}
```

Keep all three placeholders exactly as shown. LootLabs returns the link's `puid` as `click_id`; the Worker checks the click ID, reported IP, pending-link expiry, and unique postback ID before granting access.

### 4. Loader configuration

`HUB/KeySystemUi.lua` already points to the Cloudflare Worker API.

Replace only `MainScriptURL` with the raw URL of the actual TEFECI HUB main payload. The main payload was not present in this repository, so that value remains a placeholder.

## API routes

- `GET /health` — Worker and D1 status.
- `POST /api/key/start` — creates a LootLabs Content Locker link and session.
- `GET /api/key/status?userId=...` — checks the 24-hour entitlement.
- `GET /api/lootlabs/postback?click_id=...&ip=...&unique_id=...` — validates a completed task and grants access.
- `GET /complete` — completion instructions page.

## Security notes

- LootLabs API token stays in Cloudflare Worker Secrets, never in the Lua client.
- D1 stores SHA-256 hashes of session and device tokens.
- One Roblox user ID is paired with one locally stored device ID.
- Key-link creation is limited to 8 attempts per IP per minute and 8 attempts per Roblox account per minute, so rotating IPs alone does not bypass the account throttle.\n- Optional `BLOCKED_ASNS` checks Cloudflare's observed client ASN against a deny-list; configure it as a Worker variable only after verifying the ASN. This is not a universal VPN detector.\n- The backend binds each pending LootLabs completion to the exact starting IP. A VPN/proxy IP change during the task is rejected.
- Pending links expire after 2 hours; processed postback IDs are retained for 7 days.
- A VPN/IP change between link creation and task completion can cause IP validation to fail.
- Executor-side device files can be deleted or spoofed; this is a deterrent, not unbreakable client security.
- `HUB/SecretCode.lua` is client-side only. Do not treat it as a substitute for server-side game authorization.

## Deployment source

The GitHub branch `feature/lootlabs-windui-key-system` is the source branch for this Cloudflare Worker. The PR remains a draft and has not been merged into `main`.


## Game script modules

The repository keeps the HUB and game scripts in separate top-level folders. Add each game's entry script at `GAMES/<GameName>/main.lua`. The Adopt Me placeholder is `GAMES/AdoptMe/main.lua`.

Current branch HUB bootstrap loader:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/ohenyaoficial-boop/Tefeci-Hub/feature/lootlabs-windui-key-system/HUB/main.lua"))()
```

When the development branch is merged into `main`, change the raw URL branch segment from `feature/lootlabs-windui-key-system` to `main`.


Adopt Me game module loader:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/ohenyaoficial-boop/Tefeci-Hub/feature/lootlabs-windui-key-system/GAMES/AdoptMe/main.lua"))()
```

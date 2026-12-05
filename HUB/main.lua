-- TEFECI HUB bootstrap
-- Private repository files are served through the Cloudflare Worker proxy.
local source = game:HttpGet("https://tefeci-hub-site.adanalironaldo131.workers.dev/repo/HUB/KeySystemUi.lua")
assert(type(source) == "string" and #source > 0, "TEFECI HUB key UI could not be loaded from Cloudflare")
loadstring(source)()

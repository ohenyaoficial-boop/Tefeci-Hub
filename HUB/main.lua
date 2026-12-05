-- TEFECI HUB bootstrap
-- Loads the multilingual key system from the separate HUB folder.
local source = game:HttpGet("https://raw.githubusercontent.com/ohenyaoficial-boop/Tefeci-Hub/feature/lootlabs-windui-key-system/HUB/KeySystemUi.lua")
assert(type(source) == "string" and #source > 0, "TEFECI HUB key UI could not be loaded")
loadstring(source)()

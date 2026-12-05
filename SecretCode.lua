--[[
    TEFECI HUB - Main payload protection check
    Place this at the very top of the protected main script.
]]

local player = game:GetService("Players").LocalPlayer

if not _G.TEFECI_ACCESS then
    if player then
        player:Kick("TEFECI HUB: Please use the official LootLabs key system.")
    end
    return
end

local expiresAt = tonumber(_G.TEFECI_ACCESS_EXPIRES or 0)
if expiresAt > 0 and os.time() >= math.floor(expiresAt / 1000) then
    _G.TEFECI_ACCESS = nil
    if player then
        player:Kick("TEFECI HUB: Your 24-hour access has expired. Get a new key.")
    end
    return
end

print("TEFECI HUB access check passed.")

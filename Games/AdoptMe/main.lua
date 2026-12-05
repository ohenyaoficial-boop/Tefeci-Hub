-- TEFECI HUB | Runtime payload loader
-- Custom reversible byte transform. This is obfuscation, not cryptographic secrecy.
repeat task.wait() until game:IsLoaded()
local URL = "https://tefeci-hub-site.adanalironaldo131.workers.dev/repo/Games/AdoptMe/payload.enc"
local KEY = "TEFECI::LUA::RUNTIME::2026"
local function decode(blob)
    assert(type(blob) == "string", "TEFECI: payload response is not text")
    local magic, lengthText, checksumText, data = blob:match("^([^
]+)
(%d+)
(%d+)
([%x]+)$")
    assert(magic == "TEFECI1", "TEFECI: unknown payload format")
    local expectedLength = tonumber(lengthText)
    local expectedChecksum = tonumber(checksumText)
    assert(expectedLength and expectedLength > 0 and expectedLength <= 2000000, "TEFECI: invalid payload length")
    assert(#data == expectedLength * 2, "TEFECI: payload length mismatch")
    local out, checksum = {}, 0
    for i = 1, expectedLength do
        local value = tonumber(data:sub((i - 1) * 2 + 1, i * 2), 16)
        assert(value ~= nil, "TEFECI: malformed encrypted byte")
        local keyByte = string.byte(KEY, ((i - 1) % #KEY) + 1)
        local decoded = (value - keyByte - ((i * 17) % 251)) % 256
        out[i] = string.char(decoded)
        checksum = (checksum + decoded) % 4294967296
    end
    assert(checksum == expectedChecksum, "TEFECI: payload integrity check failed")
    return table.concat(out)
end
local ok, result = pcall(function()
    local response = game:HttpGet(URL)
    local source = decode(response)
    local chunk, compileError = loadstring(source)
    assert(type(chunk) == "function", compileError or "TEFECI: compile failed")
    return chunk()
end)
if not ok then warn("[TEFECI] Adopt Me loader failed: " .. tostring(result)) end

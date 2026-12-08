local DIR = "Z:/home/krane/sdrc/"
local function out(s)
    local f = io.open(DIR .. "out.txt", "a")
    if f then f:write(tostring(s) .. "\n"); f:close() end
end
_G.OUT = out
LoopAsync(300, function()
    local f = io.open(DIR .. "cmd.lua", "r")
    if not f then return false end
    local code = f:read("a"); f:close()
    os.remove(DIR .. "cmd.lua")
    ExecuteInGameThread(function()
        local fn, err = load(code, "cmd", "t", _G)
        if not fn then out("ERR " .. tostring(err)) else
            local ok, r = pcall(fn)
            out((ok and "OK " or "ERR ") .. tostring(r))
        end
        out("--END--")
    end)
    return false
end)
print("[KranesDevRC] loaded\n")

local TAG = "[__MOD__] "

local function log(msg) print(TAG .. msg .. "\n") end

local ok, cfg = pcall(require, "config")
if not ok or type(cfg) ~= "table" then
    log("config.lua broken, using defaults: " .. tostring(cfg))
    cfg = {}
end

local function tick()
end

LoopInGameThreadWithDelay(1000, function()
    local okTick, err = pcall(tick)
    if not okTick then log("tick: " .. tostring(err)) end
end)

log("loaded")

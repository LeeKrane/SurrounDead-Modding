local log = require("log")

local ok, cfg = pcall(require, "config")
if not ok or type(cfg) ~= "table" then
    log.info("config.lua broken, using defaults: " .. tostring(cfg))
    cfg = {}
end
log.verbose = cfg.debug == true

local function tick()
    log.debug("tick")
end

local function guardedTick()
    local okTick, err = pcall(tick)
    if not okTick then log.info("tick: " .. tostring(err)) end
end

LoopInGameThreadWithDelay(1000, guardedTick)

log.info("loaded" .. (log.verbose and ", debug logging on" or ""))

package.path = "./?.lua;" .. package.path

local cfg = require("config")
assert(type(cfg) == "table")
assert(cfg.debug == false, "debug off by default")

local log = require("log")
local out = {}
local realPrint = print
print = function(s) out[#out + 1] = s end
log.debug("hidden")
log.verbose = true
log.debug("shown")
log.info("info")
print = realPrint
local all = table.concat(out)
assert(not all:find("hidden", 1, true), "debug quiet when off")
assert(all:find("] debug: shown", 1, true), "debug printed when on")
assert(all:find("] info", 1, true), "info printed")

local ls = assert(io.popen("ls *.lua"))
for n in ls:lines() do
    if n ~= "selftest.lua" then
        local f = assert(io.open(n, "rb"))
        local s = f:read("*a")
        f:close()
        for _, p in ipairs({ "LoopAsync", "ExecuteWithDelay", "ExecuteAsync", "ExecuteInGameThread%(%s*function" }) do
            assert(not s:find(p), n .. " runs Lua off the game thread or passes an inline callback: " .. p)
        end
    end
end
ls:close()

print("selftest ok")

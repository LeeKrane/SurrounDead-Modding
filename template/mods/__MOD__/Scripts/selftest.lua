package.path = "./?.lua;" .. package.path

local cfg = require("config")
assert(type(cfg) == "table")

print("selftest ok")

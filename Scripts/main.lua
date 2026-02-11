local Loader = require("lib.loader")
local Persist = require("lib.persist")

local M = {
  state = {
    packs = {},
    categories = {},
    points = {},
    checked = {}
  }
}

local function log(msg)
  print("[PalworldMarkers] " .. msg)
end

function M.reload()
  log("Reloading data...")

  local categories, packs, points = Loader.load_all()
  local checked = Persist.load_checked()

  M.state.categories = categories
  M.state.packs = packs
  M.state.points = points
  M.state.checked = checked

  log(("Loaded categories=%d packs=%d points=%d checked=%d")
    :format(#categories, #packs, #points, Persist.count_checked(checked)))
end

-- Boot
M.reload()

-- (Option) expose a global so you can call it from console/debugger
_G.PalworldMarkers = M
log("Type PalworldMarkers.reload() in Lua console to reload")

return M

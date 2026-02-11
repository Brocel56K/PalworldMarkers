local Persist = {}
local json = require("lib.dkjson")

local function get_save_path()
  return "ue4ss\\Mods\\PalworldMarkers\\Save\\checked.json"
end

function Persist.count_checked(state)
  local n = 0
  for _ in pairs((state and state.checked) or {}) do n = n + 1 end
  return n
end

function Persist.load_checked()
  local path = get_save_path()
  local f = io.open(path, "r")
  if not f then return { version = 1, checked = {} } end
  local content = f:read("*a")
  f:close()

  local ok, decoded = pcall(function() return json.decode(content) end)
  if not ok or type(decoded) ~= "table" then
    return { version = 1, checked = {} }
  end
  decoded.version = decoded.version or 1
  decoded.checked = decoded.checked or {}
  return decoded
end

function Persist.save_checked(state)
  local f = io.open(get_save_path(), "w")
  if not f then return false end
  f:write(json.encode(state))
  f:close()
  return true
end

return Persist

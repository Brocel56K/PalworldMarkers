local Loader = {}
local json = require("lib.dkjson")

local function read_file(path)
  local f = io.open(path, "r")
  if not f then return nil end
  local c = f:read("*a")
  f:close()
  return c
end

local function list_json_files_under(dir)
  local cmd = ('cmd /c dir /b /s "%s\\*.json"'):format(dir)
  local p = io.popen(cmd)
  if not p then return {} end
  local files = {}
  for line in p:lines() do table.insert(files, line) end
  p:close()
  return files
end

-- IMPORTANT: relative to UE4SS working dir (...\ue4ss)
local MOD_ROOT = "ue4ss\\Mods\\PalworldMarkers"
local DATA_ROOT = MOD_ROOT .. "\\Data"
local PACKS_ROOT = DATA_ROOT .. "\\packs"

function Loader.load_all()
  local categories_path = DATA_ROOT .. "\\categories.json"

  local categories_raw = read_file(categories_path)

    local categories = {}
  if categories_raw then
    local ok, decoded = pcall(function() return json.decode(categories_raw) end)
    if ok and decoded and decoded.categories then categories = decoded.categories end
  end

  local pack_files = list_json_files_under(PACKS_ROOT)
  local packs, points = {}, {}

  for _, file in ipairs(pack_files) do
    local raw = read_file(file)
    if raw then
      local ok, decoded = pcall(function() return json.decode(raw) end)
      if ok and type(decoded) == "table" and decoded.points then
        table.insert(packs, decoded)
        for _, pt in ipairs(decoded.points) do
          pt.typeId = decoded.typeId
          pt.categoryId = decoded.categoryId
          table.insert(points, pt)
        end
      end
    end
  end

  return categories, packs, points
end

return Loader

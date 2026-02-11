local function log(x) print("[PalworldMarkers] " .. tostring(x)) end

local function exists(path)
  local f = io.open(path, "r")
  if f then f:close(); return true end
  return false
end

-- 1) Où on est ?
local p = io.popen("cmd /c cd")
local cwd = p and p:read("*l") or "<?>"
if p then p:close() end
log("CWD=" .. cwd)

-- 2) Test existence des chemins attendus
local cat = "ue4ss\\Mods\\PalworldMarkers\\Data\\categories.json"
log("exists " .. cat .. " = " .. tostring(exists(cat)))

-- 3) Liste le contenu du dossier du mod (vu depuis le CWD)
local l = io.popen('cmd /c dir "Mods\\PalworldMarkers"')
if l then
  log("dir Mods\\PalworldMarkers =")
  for line in l:lines() do
    -- évite de spammer tout le listing, affiche les lignes utiles
    if line:find("Data") or line:find("Save") or line:find("Scripts") or line:find(".json") then
      log(line)
    end
  end
  l:close()
else
  log("dir failed")
end

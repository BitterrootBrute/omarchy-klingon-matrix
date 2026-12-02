-- Klingon Matrix idle screensaver.
-- Prepend this plugin's bin so the idle launcher finds it before Omarchy's
-- packaged effects. A GitHub checkout is mode 644, so make the scripts
-- executable and install the pIqaD font when it is missing.

local source = debug.getinfo(1, "S").source or ""
local plugin_dir = source:match("^@(.+)/hypr/klingon%-matrix%.lua$")
if not plugin_dir then
  return
end

local plugin_bin = plugin_dir .. "/bin"
local omarchy_bin = (os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/bin"
local seen = {}
local kept = {}

local function prefer(entry)
  if entry ~= "" and not seen[entry] then
    seen[entry] = true
    kept[#kept + 1] = entry
  end
end

prefer(plugin_bin)
prefer(omarchy_bin)
for entry in (os.getenv("PATH") or "/usr/local/bin:/usr/bin"):gmatch("[^:]+") do
  prefer(entry)
end
hl.env("PATH", table.concat(kept, ":"))

local quote = (o and o.shell_quote) or function(value)
  return "'" .. tostring(value):gsub("'", "'\\''") .. "'"
end

local screensaver = plugin_bin .. "/omarchy-screensaver"
local install_font = plugin_bin .. "/install-font"
hl.exec_cmd("chmod +x " .. quote(screensaver) .. " " .. quote(install_font) .. " && " .. quote(install_font))

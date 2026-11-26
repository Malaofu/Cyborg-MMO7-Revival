-- Run from the addon directory with Lua 5.1.
local locale
function GetLocale() return locale end

local function Read(path)
	local file = assert(io.open(path, "rb"))
	local content = file:read("*a")
	file:close()
	return content
end

local manifest = Read("locales/Locales.xml")
local toc = Read("Cyborg-MMO7-Revival.toc")
local function LoadLocale(code)
	locale = code
	for path in manifest:gmatch('<Script file="([^"]+)"') do
		dofile("locales/" .. path)
	end
	return CyborgMMO.Core.Localization.Strings
end

dofile("Constants.lua")
local english = LoadLocale("enUS")
for button = 1, CyborgMMO.Constants.RAT_BUTTONS do
	assert(english["SlotLabel" .. button])
end
for _, code in ipairs({ "deDE", "esES", "esMX", "frFR", "itIT", "koKR", "ptBR", "ruRU", "zhCN", "zhTW" }) do
	local strings = LoadLocale(code)
	assert(rawget(strings, "Close") and strings.Close ~= english.Close, code)
	assert(strings.AddonName == english.AddonName, code)
	assert(toc:find("## Notes-" .. code .. ":", 1, true), code)
	assert(toc:find("## Category-" .. code .. ":", 1, true), code)
	for key, value in pairs(strings) do
		assert(english[key] and type(value) == "string" and value ~= "", code .. " " .. key)
	end
	for key in pairs(english) do
		assert(type(strings[key]) == "string", code .. " " .. key)
	end
	assert(strings.ModeFormat:format(3):find("3", 1, true), code)
	assert(strings.CurrentBindingFormat:format("F12"):find("F12", 1, true), code)
	assert(strings.ConfiguredKeyFormat:format("F12"):find("F12", 1, true), code)
	assert(strings.KeyUsedByFormat:format("slot-label"):find("slot-label", 1, true), code)
	local title = strings.RebindTargetFormat:format("button-label", "mode-label")
	assert(title:find("button-label", 1, true) and title:find("mode-label", 1, true), code)
end
assert(LoadLocale("enGB").BindPrompt == english.BindPrompt)
assert(LoadLocale("unknown").LauncherProfile == english.LauncherProfile)
print("Localization coverage, English fallback, and TOC metadata tests passed")

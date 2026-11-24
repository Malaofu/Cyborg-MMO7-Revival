--~ Warcraft Plugin for Cyborg MMO7
--~ Filename: core/SettingsState.lua
--~ Description: Settings normalization and defaults

CyborgMMO.Core = CyborgMMO.Core or {}
local Core = CyborgMMO.Core

Core.Settings = Core.Settings or {}
local Globals = Core.Globals

function Core.Settings.EnsureDefaults(data)
	if type(data.Settings) ~= "table" then
		data.Settings = {}
	end

	local settings = data.Settings
	for key, default in pairs(Globals.GetDefaultSettings()) do
		if type(settings[key]) ~= type(default) then
			settings[key] = default
		end
	end
	return settings
end

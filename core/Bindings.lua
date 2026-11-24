local Constants = CyborgMMO.Constants
local Core = CyborgMMO.Core
local Globals = Core.Globals
local hardwareKeys = CyborgMMO.Data.HardwareKeys

local Bindings = {}
Core.Bindings = Bindings

local activeActionKeys = {}
local modeButtons = {}

local function FillMissingKeys(saved, defaults, overrides)
	local keys = type(saved) == "table" and saved or {}
	for index, default in ipairs(defaults) do
		if type(keys[index]) ~= "string" or keys[index] == "" then
			keys[index] = overrides[index] or default
		end
	end
	return keys
end

function Bindings.InitializeProfileBindings()
	local overrides = hardwareKeys.Overrides[GetLocale()] or {}
	CyborgMMO_ProfileKeyBindings = FillMissingKeys(
		Globals.GetProfileKeyBindings(), hardwareKeys.Buttons, overrides.Buttons or {})
	CyborgMMO_ProfileModeKeyBindings = FillMissingKeys(
		Globals.GetProfileModeKeyBindings(), hardwareKeys.Modes, overrides.Modes or {})
end

function Bindings.GetButtonIndex(mode, button)
	return (mode - 1) * Constants.RAT_BUTTONS + button
end

local function BindMode(mode, key)
	local name = modeButtons[mode]
	if not name then
		local _, _, buttonName = CyborgMMO_CallbackFactory:AddCallback(function()
			Core.Rat.Model:SetMode(mode)
		end)
		name = buttonName
		modeButtons[mode] = name
	end
	SetOverrideBindingClick(CyborgMMO_CallbackFactory.Frame, true, key, name, "LeftButton")
end

function Bindings.Apply(objects)
	-- Clear existing overrides as a group before assigning any desired keys.
	-- A key can move between slots or between a slot and a mode selector.
	ClearOverrideBindings(CyborgMMO_CallbackFactory.Frame)
	for key in pairs(activeActionKeys) do
		Core.Objects.ReleaseClickBindingCallback(key)
	end

	local actionsByKey = {}
	local profileKeys = Globals.GetProfileKeyBindings()
	for mode = 1, Constants.RAT_MODES do
		for button = 1, Constants.RAT_BUTTONS do
			local object = objects[mode][button]
			local key = profileKeys[Bindings.GetButtonIndex(mode, button)]
			if object and key then
				actionsByKey[key] = object
			end
		end
	end

	-- Mode selectors take precedence over action slots using the same key.
	local modeKeys = Globals.GetProfileModeKeyBindings()
	for mode = 1, Constants.RAT_MODES do
		local key = modeKeys[mode]
		if key then
			actionsByKey[key] = nil
			BindMode(mode, key)
		end
	end

	activeActionKeys = actionsByKey
	for key, object in pairs(actionsByKey) do
		object:SetBinding(key)
	end
end

local Constants = CyborgMMO.Constants
local Core = CyborgMMO.Core
local Globals = Core.Globals
local hardwareKeys = CyborgMMO.Data.HardwareKeys

local Bindings = {}
Core.Bindings = Bindings

local activeBindings = {}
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

function Bindings.GetSlotKey(mode, button)
	local keys = Globals.GetProfileKeyBindings()
	return keys and keys[Bindings.GetButtonIndex(mode, button)]
end

function Bindings.GetKeyOwner(key)
	local binding = activeBindings[key]
	if binding then
		return binding.mode, binding.button
	end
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

local function SameBinding(previous, current)
	if not previous or not current then
		return false
	end
	if previous.object or current.object then
		return Core.Objects.SameAction(previous.object, current.object)
	end
	return previous.mode == current.mode
end

function Bindings.Apply(objects)
	local desiredBindings = {}
	for mode = 1, Constants.RAT_MODES do
		for button = 1, Constants.RAT_BUTTONS do
			local object = objects[mode][button]
			local key = Bindings.GetSlotKey(mode, button)
			if object and key then
				desiredBindings[key] = { object = object, mode = mode, button = button }
			end
		end
	end

	-- Mode selectors take precedence over action slots using the same key.
	local modeKeys = Globals.GetProfileModeKeyBindings()
	for mode = 1, Constants.RAT_MODES do
		local key = modeKeys[mode]
		if key then
			desiredBindings[key] = { mode = mode }
		end
	end

	-- Remove stale overrides before installing replacements so key swaps are safe.
	for key, previous in pairs(activeBindings) do
		if not SameBinding(previous, desiredBindings[key]) then
			Core.Objects.ClearBinding(key)
			activeBindings[key] = nil
		end
	end
	for key, binding in pairs(desiredBindings) do
		if not SameBinding(activeBindings[key], binding) then
			if binding.object then
				binding.object:SetBinding(key)
			else
				BindMode(binding.mode, key)
			end
		end
		activeBindings[key] = binding
	end
end

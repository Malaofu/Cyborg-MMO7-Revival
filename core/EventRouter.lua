--~ Warcraft Plugin for Cyborg MMO7
--~ Filename: core/EventRouter.lua
--~ Description: Event registration and startup/load-state orchestration

local REGISTERED_EVENTS = {
	"ADDON_LOADED",
	"PLAYER_ENTERING_WORLD",
	"PLAYER_REGEN_DISABLED",
	"PLAYER_REGEN_ENABLED",
	"ACTIVE_TALENT_GROUP_CHANGED",
	"PLAYER_SPECIALIZATION_CHANGED",
}

local eventHandlers = {}
local Core = CyborgMMO.Core
Core.Events = Core.Events or {}
local Globals = Core.Globals
local runtime = Core.Runtime

local function ApplyRuntimeSettings()
	local settings = runtime.settings
	Core.UI.SetOpenButtonSize(settings.Cyborg)
	Core.UI.SetMainPageSize(settings.Plugin)
	Core.UI.SetMiniMapButton(settings.MiniMapButton)
	Core.UI.SetCompartmentButton(settings.CompartmentButton)
	Core.UI.MiniMapButtonReposition(settings.MiniMapButtonAngle)
	Core.UI.SetCyborgHeadButton(settings.CyborgButton)
	Core.UI.MouseModeChange(Core.Rat.Model:GetMode())
end

local function TryAdvanceLoadState()
	if not Core.IsLoadReady() or InCombatLockdown() then
		return
	end

	if not runtime.settingsLoaded then
		ApplyRuntimeSettings()
		runtime.settingsLoaded = true
	end

	if not runtime.bindingsLoaded then
		Core.Rat.Model:LoadData()
		runtime.bindingsLoaded = true
	end
end

function eventHandlers.ADDON_LOADED(name)
	if name ~= CyborgMMO.Name or runtime.varsLoaded then
		return
	end
	runtime.settings = Core.Settings.EnsureDefaults(Globals.EnsureSaveData())
	Core.UI.Main.SetCloseOnEscape(runtime.settings.CloseOnEscape)
	Core.Localization.InitializeProfileBindings()
	Core.UI.Rebind.RefreshBindingLabels()
	runtime.varsLoaded = true
end

local function DisableOldAddon(character)
	local name = "CyborgMMO7"
	if not C_AddOns.DoesAddOnExist(name) then
		return
	end
	local enabled = C_AddOns.GetAddOnEnableState(name, character)
	if enabled == true or (type(enabled) == "number" and enabled > 0) then
		C_AddOns.DisableAddOn(name, character)
		Core.Debug.Log("Old CyborgMMO7 addon was disabled for", character)
	end
end

function eventHandlers.PLAYER_ENTERING_WORLD()
	if runtime.enteredWorld then
		return
	end
	runtime.enteredWorld = true
	local character = UnitName("player")
	DisableOldAddon(character)
	local data = Globals.GetSaveData()
	Core.SaveData.PreLoadSaveData(data, function()
		runtime.asyncDataLoaded = true
		TryAdvanceLoadState()
	end)
end

function eventHandlers.PLAYER_REGEN_DISABLED()
	if Core.UI.Main.IsOpen() then
		Core.Runtime.autoClosed = true
		Core.UI.Main.Close()
	end
end

function eventHandlers.PLAYER_REGEN_ENABLED()
	if Core.Runtime.autoClosed then
		Core.Runtime.autoClosed = false
		Core.UI.Main.Open()
	end
end

function Core.Events.RequestBindingReload()
	runtime.bindingsLoaded = false
	TryAdvanceLoadState()
end

function eventHandlers.ACTIVE_TALENT_GROUP_CHANGED()
	if runtime.settings and runtime.settings.PerSpecBindings then
		Core.Events.RequestBindingReload()
	end
end

function eventHandlers.PLAYER_SPECIALIZATION_CHANGED(unit)
	if unit == "player" then
		eventHandlers.ACTIVE_TALENT_GROUP_CHANGED()
	end
end

function Core.Events.Dispatch(event, ...)
	local handler = eventHandlers[event]
	if handler then
		handler(...)
	else
		Core.Debug.Log("Event is " .. tostring(event))
	end

	TryAdvanceLoadState()
end

function Core.Events.Loaded()
	local frames = Core.UI and Core.UI.Frames
	local mainPage = frames and frames.GetMainPage and frames.GetMainPage() or _G.CyborgMMO_MainPage
	if not mainPage then
		return
	end
	for _, eventName in ipairs(REGISTERED_EVENTS) do
		if not C_EventUtils or C_EventUtils.IsEventValid(eventName) then
			mainPage:RegisterEvent(eventName)
		end
	end
end

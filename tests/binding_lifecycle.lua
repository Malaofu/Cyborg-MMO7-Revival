-- Run from the addon directory with Lua 5.1.
local combat, spec = false, 1
local bindings, writes = {}, 0
local ticker
local itemReady = false
local cursor, cursorID
local frames = {}
local function noop() end

function CreateFrame(_, name, parent, template)
	local frame = {
		scripts = {}, attributes = {}, parent = parent, template = template,
		GetName = function() return name end,
		SetScript = function(self, script, fn) self.scripts[script] = fn end,
		GetScript = function(self, script) return self.scripts[script] end,
		SetAttribute = function(self, key, value)
			assert(not combat)
			self.attributes[key] = value
		end,
		RegisterForClicks = function(self, ...) self.clicks = { ... } end,
		SetText = function(self, value) self.text = value end,
		Show = function(self) if self.scripts.OnShow then self.scripts.OnShow() end end,
		Hide = function(self) if self.scripts.OnHide then self.scripts.OnHide() end end,
	}
	frame.CreateFontString, frame.CreateTexture = CreateFrame, CreateFrame
	if name then
		frames[name] = frame
	end
	return setmetatable(frame, { __index = function() return noop end })
end

function InCombatLockdown() return combat end
function ClearOverrideBindings(owner)
	assert(not combat and owner == CyborgMMO_CallbackFactory.Frame)
	bindings = {}
	writes = writes + 1
end
function SetOverrideBindingClick(owner, _, key, target)
	assert(not combat and owner == CyborgMMO_CallbackFactory.Frame)
	bindings[key] = frames[target]
end
function SetOverrideBindingMacro(_, _, key, name)
	assert(not combat)
	bindings[key] = name
end
function SetOverrideBindingItem(_, _, key, name)
	assert(not combat)
	bindings[key] = name
end
function GetMacroInfo(name)
	if name == "Unavailable" then return end
	return name, 123
end
function UnitName() return "Character" end
function GetLocale() return "enUS" end
function GetCursorInfo() return cursor, cursorID end
function ClearCursor() cursor, cursorID = nil, nil end
function GetBindingFromClick() end
IsShiftKeyDown = InCombatLockdown
IsControlKeyDown = noop
IsAltKeyDown = noop
UIParent = CreateFrame()
WOW_PROJECT_ID, WOW_PROJECT_MAINLINE = 1, 1
C_SpecializationInfo = { GetSpecialization = function() return spec end }
C_Item = {
	GetItemInfo = function(id)
		if id == 555 or id == 321 or itemReady then
			return "Item", nil, nil, nil, nil, nil, nil, nil, nil, 111
		end
	end,
	GetItemIconByID = function(id) if id == 556 then return 222 end end,
}
C_ToyBox = {
	GetToyInfo = function(id) if id == 555 then return id, "Toy", 333 end end,
	PickupToyBoxItem = function(id) cursor, cursorID = "item", id end,
}
function PlayerHasToy(id) return id == 555 or id == 556 end
function UseToy() error("Toy activation must use Blizzard's secure button template") end
C_Timer = {
	NewTicker = function(_, fn)
		ticker = { Tick = fn, Cancel = function(self) self.cancelled = true end }
	end,
}

local disabled
C_AddOns = {
	DoesAddOnExist = function(name) return name == "CyborgMMO7" end,
	GetAddOnEnableState = function(name, character)
		assert(name == "CyborgMMO7" and character == "Character")
		return 2
	end,
	DisableAddOn = function(name, character)
		assert(name == "CyborgMMO7" and character == "Character")
		disabled = true
	end,
}

local unfilteredMount
C_MountJournal = {
	GetMountInfoByID = function(id) if id == 7 then return "Mount", 42, 123 end end,
	GetNumDisplayedMounts = function() return 0 end,
	GetDisplayedMountInfo = function() error("No mounts are displayed") end,
	SummonByID = function(id) unfilteredMount = id end,
}

assert(loadfile("Constants.lua"))("Cyborg-MMO7-Revival")
for _, path in ipairs({
	"data/HardwareKeys.lua", "locales/Locales.lua", "locales/enUS.lua",
	"CallbackFactory.lua", "objects/Core.lua", "objects/ObjectMacro.lua", "objects/ObjectItem.lua", "objects/ObjectToy.lua",
	"objects/ObjectCallback.lua", "objects/ObjectMount.lua", "core/Globals.lua",
	"core/Bindings.lua", "core/RuntimeState.lua", "core/SettingsState.lua", "core/RatStorage.lua",
	"core/SaveData.lua", "core/EventRouter.lua", "RatPageModel.lua", "RatPageController.lua",
}) do
	dofile(path)
end

local core = CyborgMMO.Core
core.Debug = { Log = noop }
local closeOnEscape
local main = { IsOpen = noop, SetCloseOnEscape = function(enabled) closeOnEscape = enabled end }
core.UI = setmetatable({ Main = main }, { __index = function() return noop end })
Settings = { RegisterCanvasLayoutSubcategory = noop, RegisterAddOnCategory = noop }
CyborgMMO_OptionPage = {}
dofile("ui/RebindPage.lua")
dofile("ui/BindingDialog.lua")

-- SavedVariables arrive after Lua modules have loaded.
CyborgMMO7SaveData = {
	Settings = { PerSpecBindings = true, MiniMapButton = false },
	Rat = {
		[1] = {
			[1] = { [1] = { type = "macro", detail = "First" }, [3] = { type = "macro", detail = "Third" } },
			[2] = { [1] = { type = "item", detail = 555 } },
			[3] = { [13] = { type = "mount", detail = 7 } },
		},
		[2] = { [1] = { [1] = { type = "macro", detail = "OtherSpec" } } },
	},
}
CyborgMMO_ProfileKeyBindings = { "F1", "F2", "F3" }
CyborgMMO_ProfileModeKeyBindings = { "F4", "F5", "F6" }

core.Events.Dispatch("ADDON_LOADED", "OtherAddon")
assert(not core.Runtime.varsLoaded)
core.Events.Dispatch("ADDON_LOADED", CyborgMMO.Name)
assert(CyborgMMO_ProfileKeyBindings[1] == "F1" and CyborgMMO_ProfileKeyBindings[13])
assert(closeOnEscape == true and CyborgMMO7SaveData.Settings.CloseOnEscape == true)
core.Events.Dispatch("PLAYER_ENTERING_WORLD")

local saved = CyborgMMO7SaveData
local model = core.Rat.Model
assert(disabled and core.Runtime.bindingsLoaded and not ticker)
assert(bindings.F1 == "First" and bindings.F3 == "Third")
assert(not saved.Settings.MiniMapButton)
saved.Settings.Cyborg = 1
assert(core.Globals.GetDefaultSettings().Cyborg == 0.75)

local mountKey = CyborgMMO_ProfileKeyBindings[39]
bindings[mountKey]:GetScript("OnClick")()
assert(unfilteredMount == 7)
local oldToyKey = CyborgMMO_ProfileKeyBindings[14]
local toyButton = bindings[oldToyKey]
assert(toyButton.attributes.toy == 555 and saved.Rat[1][2][1].type == "item")

-- A move from a later slot to an earlier slot must survive clearing the old key.
CyborgMMO_ProfileKeyBindings[1], CyborgMMO_ProfileKeyBindings[3] = "F3", "F1"
core.Events.RequestBindingReload()
assert(bindings.F3 == "First" and bindings.F1 == "Third")
CyborgMMO_ProfileKeyBindings[2] = "F3" -- Empty slots cannot clear another slot's key.
core.Events.RequestBindingReload()
assert(bindings.F3 == "First")
CyborgMMO_ProfileModeKeyBindings[2] = "F3"
core.Events.RequestBindingReload()
bindings.F3:GetScript("OnClick")()
assert(model:GetMode() == 2)
CyborgMMO_ProfileModeKeyBindings[2] = "F5"
core.Events.RequestBindingReload()
assert(bindings.F3 == "First")

-- The binding dialog uses the hexadecimal row's label and correct binding index.
local lastButton = frames.CyborgMMO_OptionSubPageRebindMouseRowDMode3
lastButton:GetScript("OnClick")()
local dialog = core.UI.BindingDialog
assert(dialog.ButtonName.text == "Thumb wheel clockwise — Mode 3")
dialog.Frame:GetScript("OnClick")(dialog.Frame, "Button5")
assert(lastButton.text == "BUTTON5" and CyborgMMO_ProfileKeyBindings[39] == "BUTTON5")
assert(bindings.BUTTON5 and not bindings["ALT-CTRL-END"])
lastButton:GetScript("OnClick")()
dialog.Frame:GetScript("OnKeyDown")(dialog.Frame, "ESCAPE")
core.UI.Rebind.SetNewKeybind("F11")
assert(CyborgMMO_ProfileKeyBindings[39] == "BUTTON5")

-- Reload requests coalesce in combat; notifications for other players are ignored.
local before = writes
core.Events.Dispatch("PLAYER_SPECIALIZATION_CHANGED", "party1")
assert(writes == before)
combat, spec = true, 2
core.Events.Dispatch("PLAYER_SPECIALIZATION_CHANGED", "player")
core.Events.RequestBindingReload()
assert(writes == before and bindings.F3 == "First")
assert(not model:CanEdit())
combat = false
core.Events.Dispatch("PLAYER_REGEN_ENABLED")
assert(writes == before + 1 and bindings.F3 == "OtherSpec" and not bindings.F1)

-- Unavailable actions are retained when a different slot is edited.
spec = 1
local unresolved = { type = "macro", detail = "Unavailable" }
saved.Rat[1][1][9] = unresolved
core.Events.Dispatch("PLAYER_SPECIALIZATION_CHANGED", "player")
model:SetObjectOnButton(3, 1, nil)
assert(saved.Rat[1][1][9] == unresolved)
assert(not saved.Rat[1][1][3] and not bindings.F1)
assert(saved.Rat[2][1][1].detail == "OtherSpec")

model:SetMode(1)
cursor = "money"
core.Rat.Controller:SlotClicked({ Id = 1 })
assert(cursor == "money" and saved.Rat[1][1][1].detail == "First")

-- Drop a collected Toy Box item through the actual assignment view.
local slot = CreateFrame("CheckButton", "ToyTestSlot")
slot.GetID = function() return 3 end
core.UI.RatPageView = {}
core.UI.FrameLookup = {
	GetRatModeButton = noop,
	GetRatSlotButton = function(_, id) if id == 3 then return slot end end,
}
dofile("RatPageView.lua")
core.UI.RatPageView.RatPageOnLoad(CreateFrame("Frame", "ToyTestPage"))
C_ToyBox.PickupToyBoxItem(555)
slot:GetScript("OnReceiveDrag")(slot)
assert(not cursor and saved.Rat[1][1][3].type == "toy" and saved.Rat[1][1][3].detail == 555)
assert(model:GetObjectOnButton(3).texture == 333)
assert(bindings.F1 == toyButton and toyButton.parent == UIParent)
assert(toyButton.template == "SecureActionButtonTemplate" and toyButton.attributes.type == "toy")
assert(toyButton.clicks[1] == "LeftButtonDown" and toyButton.clicks[2] == "LeftButtonUp")
assert(not toyButton:GetScript("OnClick"))
slot:GetScript("OnReceiveDrag")(slot) -- An empty drop must leave the current assignment in place.
core.Events.RequestBindingReload()
assert(bindings.F1 == toyButton and model:GetObjectOnButton(3).detail == 555)
slot:GetScript("OnMouseDown")(slot, "LeftButton")
assert(cursor == "item" and cursorID == 555 and not bindings.F1 and not saved.Rat[1][1][3])

-- An explicit toy payload can bind with no cached Toy Box information.
cursor, cursorID = "toy", 556
slot:GetScript("OnReceiveDrag")(slot)
assert(model:GetObjectOnButton(3).texture == 222 and bindings.F1.attributes.toy == 556)
local toyBox = C_ToyBox
C_ToyBox = nil
core.Events.RequestBindingReload()
assert(not bindings.F1 and saved.Rat[1][1][3].detail == 556)
C_ToyBox = toyBox
core.Events.RequestBindingReload()
assert(bindings.F1.attributes.toy == 556)

-- Replacing a toy with a bag item restores the ordinary item binding.
cursor, cursorID = "item", 321
slot:GetScript("OnReceiveDrag")(slot)
assert(bindings.F1 == "Item" and saved.Rat[1][1][3].type == "item")
assert(cursor == "item" and cursorID == 556) -- The replaced toy goes back on the cursor.

-- Callback buttons are released when their action is replaced.
model:SetObjectOnButton(1, 1, core.Objects.Create("callback", "Map"))
local callback = bindings.F3
assert(callback and callback:GetScript("OnClick"))
model:SetObjectOnButton(1, 1, core.Objects.Create("macro", "Replacement"))
assert(not CyborgMMO_ObjectInternals.CallbackByBindingKey.F3 and bindings.F3 == "Replacement")
assert(callback == bindings.BUTTON5 or callback:GetScript("OnClick") == nil)

local completions = 0
local uncached = { Rat = { { [2] = { [13] = { type = "item", detail = 123 } } } } }
local function Complete() completions = completions + 1 end
core.SaveData.PreLoadSaveData(uncached, Complete)
ticker:Tick()
assert(not ticker.cancelled and completions == 0)
itemReady = true
ticker:Tick()
assert(ticker.cancelled and completions == 1)
itemReady = false
core.SaveData.PreLoadSaveData(uncached, Complete)
for _ = 1, 15 do ticker:Tick() end
assert(ticker.cancelled and completions == 2)
print("Binding lifecycle, rebind, and SavedVariables regression tests passed")

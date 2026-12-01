-- Run from the addon directory with Lua 5.1.
local combat, spec = false, 1
local bindings, writes = {}, 0
local writesByKey, messages = {}, {}
local ticker
local itemReady = false
local cursor, cursorID
local frames = {}
local eventFrames = {}
local shortcutCursor
local function noop() end

function CreateFrame(_, name, parent, template)
	local frame = {
		scripts = {}, attributes = {}, parent = parent, template = template,
		GetName = function() return name end,
		SetScript = function(self, script, fn) self.scripts[script] = fn end,
		GetScript = function(self, script) return self.scripts[script] end,
		RegisterEvent = function(self, event)
			assert(not eventFrames[event])
			eventFrames[event] = self
		end,
		UnregisterEvent = function(self, event)
			assert(eventFrames[event] == self)
			eventFrames[event] = nil
		end,
		SetAttribute = function(self, key, value)
			assert(not combat)
			self.attributes[key] = value
		end,
		RegisterForClicks = function(self, ...) self.clicks = { ... } end,
		SetText = function(self, value) self.text = value end,
		SetTexture = function(self, value) self.texture = value end,
		SetNormalTexture = function(self) self.normal = self:CreateTexture() end,
		GetNormalTexture = function(self) return self.normal end,
		SetHighlightTexture = function(self) self.highlight = self:CreateTexture() end,
		GetHighlightTexture = function(self) return self.highlight end,
		SetVertexColor = function(self, ...) self.color = { ... } end,
		SetScale = function(self, value) self.scale = value end,
		SetPoint = function(self, ...) self.point = { ... } end,
		SetFrameStrata = function(self, value)
			if value == "TOOLTIP" then shortcutCursor = self end
		end,
		Show = function(self)
			self.shown = true
			if self.scripts.OnShow then self.scripts.OnShow() end
		end,
		Hide = function(self)
			self.shown = false
			if self.scripts.OnHide then self.scripts.OnHide() end
		end,
	}
	frame.CreateFontString, frame.CreateTexture = CreateFrame, CreateFrame
	if name then
		frames[name] = frame
	end
	return setmetatable(frame, { __index = function() return noop end })
end

local function Dispatch(event, ...)
	local frame = assert(eventFrames[event], event)
	frame:GetScript("OnEvent")(frame, event, ...)
end

function InCombatLockdown() return combat end
local function WriteBinding(key, action)
	assert(not combat)
	bindings[key] = action
	writesByKey[key] = (writesByKey[key] or 0) + 1
	writes = writes + 1
end
function SetOverrideBinding(owner, _, key, action)
	assert(owner == CyborgMMO_CallbackFactory.Frame)
	WriteBinding(key, action)
end
function SetOverrideBindingClick(owner, _, key, target)
	assert(frames[target])
	SetOverrideBinding(owner, true, key, frames[target])
end
SetOverrideBindingMacro = SetOverrideBinding
SetOverrideBindingItem = SetOverrideBinding
SetOverrideBindingSpell = SetOverrideBinding
NUM_CHAT_WINDOWS = 1
function GetChatWindowInfo() return "Debug" end
ChatFrame1 = { AddMessage = function(_, message) table.insert(messages, message) end }
function GetMacroInfo(name)
	if name == "Unavailable" then return end
	return name, 123
end
function UnitName() return "Character" end
function GetLocale() return "enUS" end
function GetCursorInfo() return cursor, cursorID end
function GetCursorPosition() return 20, 40 end
function ClearCursor() cursor, cursorID = nil, nil end
PlaySound = noop
SOUNDKIT = { IG_ABILITY_ICON_DROP = 1 }
function GetBindingFromClick() end
IsShiftKeyDown = InCombatLockdown
IsControlKeyDown = noop
IsAltKeyDown = noop
UIParent = CreateFrame()
UIParent.GetEffectiveScale = function() return 1 end
Minimap = { GetWidth = function() return 140 end }
WOW_PROJECT_ID, WOW_PROJECT_MAINLINE = 1, 1
C_EventUtils = { IsEventValid = function(event) return event ~= "ACTIVE_TALENT_GROUP_CHANGED" end }
C_SpecializationInfo = { GetSpecialization = function() return spec end }
C_Spell = { GetSpellInfo = function() return { name = "Fishing", iconID = 22 } end }
C_PetJournal = {
	GetPetInfoByPetID = function() return 1, "Azurky", nil, nil, nil, nil, nil, "Species", 222 end,
}
local equipmentSetExists = true
local equippedSet
C_EquipmentSet = {
	GetEquipmentSetID = function() if equipmentSetExists then return 0 end end,
	GetEquipmentSetInfo = function() return "Raid set", 333 end,
	UseEquipmentSet = function(id)
		assert(id == 0)
		equippedSet = id
	end,
	PickupEquipmentSet = function(id)
		assert(id == 0)
		cursor, cursorID = "equipmentset", "Raid set"
	end,
}
C_Item = {
	GetItemInfo = function(id)
		if id == 555 or id == 321 or itemReady then
			return id == 321 and "Healing Potion" or "Item", nil, nil, nil, nil, nil, nil, nil, nil, 111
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
	"objects/ObjectCallback.lua", "objects/ObjectMount.lua", "objects/ObjectSpell.lua",
	"objects/CallbackIcons.lua",
	"objects/ObjectBattlePet.lua", "objects/ObjectEquipmentSet.lua", "core/Globals.lua", "core/Debug.lua",
	"core/Bindings.lua", "core/RuntimeState.lua", "core/SettingsState.lua", "core/RatStorage.lua",
	"core/SaveData.lua", "core/EventRouter.lua", "RatPageModel.lua", "RatPageController.lua",
}) do
	dofile(path)
end

local core = CyborgMMO.Core
local closeOnEscape
local mainOpen = false
local main = {
	IsOpen = function() return mainOpen end,
	Open = function() mainOpen = true end,
	Close = function() mainOpen = false end,
	SetCloseOnEscape = function(enabled) closeOnEscape = enabled end,
}
core.UI = { Main = main, Tooltip = {} }
dofile("core/UIStateApply.lua")
dofile("ui/Frames.lua")
dofile("ui/OpenHeadButton.lua")
dofile("ui/MinimapButton.lua")
dofile("ui/CompartmentButton.lua")
local assignmentWindow = CreateFrame("Frame")
core.UI.Frames.SetMainPage(assignmentWindow)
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

assert(not eventFrames.ACTIVE_TALENT_GROUP_CHANGED)
Dispatch("ADDON_LOADED", "OtherAddon")
assert(not core.Runtime.varsLoaded)
Dispatch("ADDON_LOADED", CyborgMMO.Name)
assert(CyborgMMO_ProfileKeyBindings[1] == "F1" and CyborgMMO_ProfileKeyBindings[13])
assert(closeOnEscape == true and CyborgMMO7SaveData.Settings.CloseOnEscape == true)
Dispatch("PLAYER_ENTERING_WORLD")

local saved = CyborgMMO7SaveData
local model = core.Rat.Model
assert(disabled and core.Runtime.bindingsLoaded and not ticker)
assert(bindings.F1 == "First" and bindings.F3 == "Third")
assert(not saved.Settings.MiniMapButton)
local launcher = core.UI.Frames.GetOpenButtonPage()
local minimapButton = core.UI.Frames.GetMiniMapButton()
assert(launcher.shown and launcher.scale == 0.75 and assignmentWindow.scale == 0.75)
assert(minimapButton.shown == false and minimapButton.point[2] == "Minimap")
assert(core.UI.Frames.GetMiniMapIcon().color[1] == 1)
assert(core.UI.Frames.GetOpenButtonControl():GetNormalTexture().color[4] == 0.75)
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
assert(messages[#messages]:find("Changed key for Thumb wheel clockwise — Mode 3 from ALT-CTRL-END to BUTTON5", 1, true))
local rebindWrites, rebindMessages = writes, #messages
lastButton:GetScript("OnClick")()
dialog.Frame:GetScript("OnClick")(dialog.Frame, "Button5")
assert(writes == rebindWrites and #messages == rebindMessages)
lastButton:GetScript("OnClick")()
dialog.Frame:GetScript("OnKeyDown")(dialog.Frame, "ESCAPE")
core.UI.Rebind.SetNewKeybind("F11")
assert(CyborgMMO_ProfileKeyBindings[39] == "BUTTON5")

-- Reload requests coalesce in combat; notifications for other players are ignored.
local before = writes
Dispatch("PLAYER_SPECIALIZATION_CHANGED", "party1")
assert(writes == before)
combat, spec = true, 2
main.Open()
Dispatch("PLAYER_REGEN_DISABLED")
assert(not mainOpen)
Dispatch("PLAYER_SPECIALIZATION_CHANGED", "player")
core.Events.RequestBindingReload()
assert(writes == before and bindings.F3 == "First")
assert(not model:CanEdit())
combat = false
Dispatch("PLAYER_REGEN_ENABLED")
assert(mainOpen and writes > before and bindings.F3 == "OtherSpec" and not bindings.F1)
before = writes
main.Close()
Dispatch("PLAYER_REGEN_ENABLED")
assert(not mainOpen and writes == before)

-- Unavailable actions are retained when a different slot is edited.
spec = 1
local unresolved = { type = "macro", detail = "Unavailable" }
saved.Rat[1][1][9] = unresolved
Dispatch("PLAYER_SPECIALIZATION_CHANGED", "player")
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
local modeFrames = {}
for mode = 1, CyborgMMO.Constants.RAT_MODES do
	local modeFrame = CreateFrame("Button")
	modeFrame.GetID = function() return mode end
	modeFrames[mode] = modeFrame
end
core.UI.RatPageView = {}
core.UI.FrameLookup = {
	GetRatModeButton = function(_, mode) return modeFrames[mode] end,
	GetRatSlotButton = function(_, id) if id == 3 then return slot end end,
}
GameTooltip = {
	SetOwner = function(self, owner) self.owner, self.lines = owner, {} end,
	IsOwned = function(self, owner) return self.owner == owner end,
	ClearLines = function(self) self.lines = {} end,
	SetText = function(self, value) self.lines[1] = value end,
	AddLine = function(self, value) table.insert(self.lines, value) end,
	Show = function(self) self.shown = true end,
	Hide = function(self) self.shown, self.owner = false, nil end,
}
dofile("ui/Tooltip.lua")
dofile("RatPageView.lua")
core.UI.RatPageView.RatPageOnLoad(CreateFrame("Frame", "ToyTestPage"))
modeFrames[1]:GetScript("OnClick")(modeFrames[1])
assert(model:GetMode() == 2 and modeFrames[2].shown and not modeFrames[1].shown)
model:SetMode(1)

model:SetObjectOnButton(13, 1, core.Objects.Create("spell", 7620))
local fishingKey = CyborgMMO_ProfileKeyBindings[13]
assert(messages[#messages]:find("Bound Fishing to Thumb wheel clockwise — Mode 1 (" .. fishingKey .. ")", 1, true))
local fishingWrites = writesByKey[fishingKey]
local modeWrites = writesByKey.F4
local messageCount = #messages
before = writes
ClearCursor()
slot:GetScript("OnMouseDown")(slot, "LeftButton")
core.Events.RequestBindingReload()
assert(writes == before and #messages == messageCount)
slot:GetScript("OnEnter")(slot)
assert(GameTooltip.shown and GameTooltip:IsOwned(slot))
assert(GameTooltip.lines[1] == "Empty slot" and GameTooltip.lines[2] == "Button 2 — Mode 1")
assert(GameTooltip.lines[3] == "Configured key: F1")

C_ToyBox.PickupToyBoxItem(555)
slot:GetScript("OnReceiveDrag")(slot)
assert(not cursor and saved.Rat[1][1][3].type == "toy" and saved.Rat[1][1][3].detail == 555)
assert(writes == before + 1 and #messages == messageCount + 1)
assert(messages[#messages]:find("Bound Toy to Button 2 — Mode 1 (F1)", 1, true))
assert(GameTooltip.lines[1] == "Toy" and #GameTooltip.lines == 3)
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
assert(messages[#messages]:find("Removed Toy from Button 2 — Mode 1 (F1)", 1, true))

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
assert(bindings.F1 == "Healing Potion" and saved.Rat[1][1][3].type == "item")
assert(cursor == "item" and cursorID == 556) -- The replaced toy goes back on the cursor.
assert(messages[#messages]:find("with Healing Potion on Button 2 — Mode 1 (F1)", 1, true))
assert(writesByKey[fishingKey] == fishingWrites and writesByKey.F4 == modeWrites)
assert(GameTooltip.lines[1] == "Healing Potion")

-- The open tooltip follows the active mode and effective key owner.
model:SetMode(2)
assert(GameTooltip.lines[1] == "Empty slot" and GameTooltip.lines[2] == "Button 2 — Mode 2")
model:SetMode(1)
CyborgMMO_ProfileModeKeyBindings[2] = "F1"
core.Events.RequestBindingReload()
assert(GameTooltip.lines[4] == "Key used by Mode switch — Mode 2.")
CyborgMMO_ProfileModeKeyBindings[2] = "F5"
core.Events.RequestBindingReload()
assert(GameTooltip.lines[1] == "Healing Potion" and #GameTooltip.lines == 3)
slot:GetScript("OnLeave")(slot)
assert(not GameTooltip.shown)
slot:GetScript("OnEnter")(slot)
slot:GetScript("OnHide")(slot)
assert(not GameTooltip.shown)
local otherOwner = {}
GameTooltip:SetOwner(otherOwner)
GameTooltip:Show()
slot:GetScript("OnLeave")(slot)
assert(GameTooltip.shown and GameTooltip:IsOwned(otherOwner))

for _, example in ipairs({
	{ "battlepet", "BattlePet-0-000000159BB7", "Azurky" },
	{ "mount", 7, "Mount" },
	{ "equipmentset", "Raid set", "Raid set" },
}) do
	local count = #messages
	model:SetObjectOnButton(3, 1, core.Objects.Create(example[1], example[2]))
	assert(#messages == count + 1 and messages[#messages]:find("with " .. example[3], 1, true))
end

-- Duplicated keys report the slot that owns the effective binding.
model:SetObjectOnButton(2, 1, core.Objects.Create("macro", "Shared key"))
model:SetObjectOnButton(1, 1, core.Objects.Create("macro", "Shadowed"))
assert(bindings.F3 == "Shared key")
assert(messages[#messages]:find("F3 is used by Forward button — Mode 1", 1, true))
model:SetObjectOnButton(2, 1, nil)
assert(bindings.F3 == "Shadowed")

-- Callback buttons are released when their action is replaced.
model:SetObjectOnButton(1, 1, core.Objects.Create("callback", "Map"))
assert(messages[#messages]:find("World Map", 1, true))
local callback = bindings.F3
assert(callback and callback:GetScript("OnClick"))
model:SetObjectOnButton(1, 1, core.Objects.Create("macro", "Replacement"))
assert(not CyborgMMO_ObjectInternals.CallbackByBindingKey.F3 and bindings.F3 == "Replacement")
assert(callback == bindings.BUTTON5 or callback:GetScript("OnClick") == nil)

-- A shortcut can be dragged onto an occupied slot, picked up, and moved to another.
local questLog = CreateFrame("Button", "QuestLogShortcut")
core.CallbackIcons.new(questLog, "QuestLog")
core.UI.Tooltip.ShowShortcutTooltip(questLog)
assert(GameTooltip.lines[1] == "Quest Log" and GameTooltip.lines[2] == "View your current quests.")
slot.IsVisible, slot.IsMouseOver = function() return true end, function() return true end
ClearCursor()
core.CallbackIcons.OnDragStart(questLog)
assert(not GameTooltip.shown and shortcutCursor.icon.texture == questLog.wowObject.texture)
assert(shortcutCursor.point[1] == "CENTER" and shortcutCursor.point[2] == UIParent)
assert(shortcutCursor.point[3] == "BOTTOMLEFT")
UIParent.GetEffectiveScale = function() return 2 end
shortcutCursor:GetScript("OnUpdate")(shortcutCursor)
assert(shortcutCursor.point[4] == 10 and shortcutCursor.point[5] == 20)
core.CallbackIcons.OnDragStop()
assert(saved.Rat[1][1][3].detail == "QuestLog")
assert(cursor == "equipmentset" and cursorID == "Raid set")
ClearCursor()
slot:GetScript("OnMouseDown")(slot, "LeftButton")
assert(not saved.Rat[1][1][3])
core.Rat.Controller:SlotClicked({ Id = 2 })
assert(saved.Rat[1][1][2].detail == "QuestLog")

-- Replacing an assigned shortcut puts it on the cursor. Right-click cancels it.
cursor, cursorID = "item", 321
core.Rat.Controller:SlotClicked({ Id = 2 })
assert(saved.Rat[1][1][2].type == "item")
shortcutCursor:GetScript("OnEvent")(shortcutCursor, "GLOBAL_MOUSE_DOWN", "RightButton")
assert(not core.CallbackIcons.TakePickup())

-- A Blizzard cursor payload takes priority over a carried shortcut.
questLog.wowObject:Pickup()
cursor, cursorID = "item", 321
shortcutCursor:GetScript("OnUpdate")(shortcutCursor)
assert(not core.CallbackIcons.TakePickup() and cursor == "item")

-- A set can disappear while its action is still bound.
ClearCursor()
model:SetObjectOnButton(3, 1, core.Objects.Create("equipmentset", "Raid set"))
local equip = bindings.F1:GetScript("OnClick")
equip()
assert(equippedSet == 0)
equipmentSetExists = false
equippedSet = nil
equip()
assert(equippedSet == nil)
slot:GetScript("OnMouseDown")(slot, "LeftButton")
assert(not cursor and not bindings.F1 and not saved.Rat[1][1][3])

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

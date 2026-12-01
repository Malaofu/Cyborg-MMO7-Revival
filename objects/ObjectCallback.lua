--~ Warcraft Plugin for Cyborg MMO7
--~ Filename: objects/ObjectCallback.lua
--~ Description: Callback-backed object model

local O = CyborgMMO_ObjectInternals
local Core = CyborgMMO.Core

local WowCallback_methods = setmetatable({}, {__index = O.WowObject_methods})
local WowCallback_mt = {__index = WowCallback_methods}

local callbackNames = {
	CharacterPage = BINDING_NAME_TOGGLECHARACTER0 or "Character",
	Inventory = BINDING_NAME_TOGGLEALLBAGS or "Inventory",
	Spellbook = BINDING_NAME_TOGGLESPELLBOOK or "Spellbook",
	Macros = MACROS or "Macros",
	Achievement = BINDING_NAME_TOGGLEACHIEVEMENT or "Achievements",
	QuestLog = BINDING_NAME_TOGGLEQUESTLOG or "Quest Log",
	Map = BINDING_NAME_TOGGLEWORLDMAP or "World Map",
}

local function WowCallback(callbackName)
	if type(callbackName) ~= "string" then
		return nil
	end
	local self = O.WowObject("callback", callbackName, "")
	local command = CyborgMMO_CallbackFactory:GetPanelBinding(callbackName)
	self.name = command == "TOGGLELEGACYSYSTEM" and (BINDING_NAME_TOGGLELEGACYSYSTEM or "Legacy")
		or callbackNames[callbackName] or callbackName
	self.descriptionKey = command == "TOGGLELEGACYSYSTEM" and "ShortcutLegacy" or "Shortcut" .. callbackName
	self.callbackName = callbackName
	self.texture = O.MEDIA_PATH .. callbackName .. "Unselected"
	setmetatable(self, WowCallback_mt)
	return self
end

function WowCallback_methods:SetTextures(buttonFrame)
	buttonFrame:SetNormalTexture(O.MEDIA_PATH .. self.callbackName .. "Unselected")
	buttonFrame:SetPushedTexture(O.MEDIA_PATH .. self.callbackName .. "Down")
	buttonFrame:SetHighlightTexture(O.MEDIA_PATH .. self.callbackName .. "Over")
end

function WowCallback_methods:DoAction()
	local action = CyborgMMO_CallbackFactory:GetCallback(self.callbackName)
	if action then
		action()
	end
end

function WowCallback_methods:Pickup()
	PlaySound(SOUNDKIT.IG_ABILITY_ICON_DROP)
	ClearCursor()
	Core.CallbackIcons.Pickup(self)
end

function WowCallback_methods:SetBinding(key)
	local binding = CyborgMMO_CallbackFactory:GetPanelBinding(self.callbackName)
	if binding then
		-- Use the native binding dispatcher, not an addon OnClick callback.
		Core.Objects.ReleaseClickBindingCallback(key)
		SetOverrideBinding(CyborgMMO_CallbackFactory.Frame, true, key, binding)
		return
	end
	O.SetClickBindingWithCallback(key, function(...)
		return self:DoAction(...)
	end)
end

O.CreateCallbackObject = WowCallback
CyborgMMO.Core.Objects.RegisterFactory("callback", WowCallback)

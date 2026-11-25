--~ Warcraft Plugin for Cyborg MMO7
--~ Filename: objects/ObjectSpell.lua
--~ Description: Spell-backed object model

local O = CyborgMMO_ObjectInternals

local WowSpell_methods = setmetatable({}, {__index = O.WowObject_methods})
local WowSpell_mt = {__index = WowSpell_methods}

local function WowSpell(spellID)
	if type(spellID) ~= "number" and type(spellID) ~= "string" then
		return nil
	end
	local info = C_Spell.GetSpellInfo(spellID)
	if not info or not info.name or not info.iconID then
		return nil
	end

	local self = O.WowObject("spell", spellID)
	self.spellID = spellID
	self.bindingName = info.name
	self.texture = info.iconID
	setmetatable(self, WowSpell_mt)
	return self
end

function WowSpell_methods:Pickup()
	ClearCursor()
	return C_Spell.PickupSpell(self.spellID)
end

function WowSpell_methods:SetBinding(key)
	SetOverrideBindingSpell(CyborgMMO_CallbackFactory.Frame, true, key, self.bindingName)
end

CyborgMMO.Core.Objects.RegisterFactory("spell", WowSpell)

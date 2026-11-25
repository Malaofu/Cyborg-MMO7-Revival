--~ Warcraft Plugin for Cyborg MMO7
--~ Filename: objects/ObjectBattlePet.lua
--~ Description: Battle-pet-backed object model

local O = CyborgMMO_ObjectInternals

local WowBattlePet_methods = setmetatable({}, {__index = O.WowObject_methods})
local WowBattlePet_mt = {__index = WowBattlePet_methods}

local function WowBattlePet(petID)
	if not C_PetJournal or type(petID) ~= "string" then
		return nil
	end
	local _, customName, _, _, _, _, _, speciesName, texture = C_PetJournal.GetPetInfoByPetID(petID)
	if not texture then
		return nil
	end

	local self = O.WowObject("battlepet", petID)
	self.name = customName and customName ~= "" and customName or speciesName
	self.petID = petID
	self.texture = texture
	setmetatable(self, WowBattlePet_mt)
	return self
end

function WowBattlePet_methods:DoAction()
	C_PetJournal.SummonPetByGUID(self.petID)
end

function WowBattlePet_methods:Pickup()
	return C_PetJournal.PickupPet(self.petID)
end

function WowBattlePet_methods:SetBinding(key)
	O.SetClickBindingWithCallback(key, function()
		self:DoAction()
	end)
end

CyborgMMO.Core.Objects.RegisterFactory("battlepet", WowBattlePet)

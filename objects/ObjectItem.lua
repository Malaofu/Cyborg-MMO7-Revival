--~ Warcraft Plugin for Cyborg MMO7
--~ Filename: objects/ObjectItem.lua
--~ Description: Item-backed object model

local O = CyborgMMO_ObjectInternals

local WowItem_methods = setmetatable({}, {__index = O.WowObject_methods})
local WowItem_mt = {__index = WowItem_methods}

local function WowItem(itemID)
	if type(itemID) ~= "number" and type(itemID) ~= "string" then
		return nil
	end
	-- Toy Box drags and older saved toy assignments can use the item type.
	if type(itemID) == "number" and PlayerHasToy and PlayerHasToy(itemID) then
		local toy = CyborgMMO.Core.Objects.Create("toy", itemID)
		if toy then
			return toy
		end
	end
	local name, _, _, _, _, _, _, _, _, texture = C_Item.GetItemInfo(itemID)
	if not name or not texture then
		return nil
	end

	local self = O.WowObject("item", itemID)
	self.itemID = itemID
	self.bindingName = name
	self.texture = texture
	setmetatable(self, WowItem_mt)
	return self
end

function WowItem_methods:Pickup()
	ClearCursor()
	return C_Item.PickupItem(self.itemID)
end

function WowItem_methods:SetBinding(key)
	SetOverrideBindingItem(CyborgMMO_CallbackFactory.Frame, true, key, self.bindingName)
end

CyborgMMO.Core.Objects.RegisterFactory("item", WowItem)


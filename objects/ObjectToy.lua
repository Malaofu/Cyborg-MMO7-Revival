local O = CyborgMMO_ObjectInternals
local Core = CyborgMMO.Core

local toyButtons = {}
local Toy = setmetatable({}, { __index = O.WowObject_methods })
local toyMetatable = { __index = Toy }

local function CreateToy(itemID)
	if not C_ToyBox or not C_ToyBox.GetToyInfo or not C_ToyBox.PickupToyBoxItem
		or type(itemID) ~= "number" or itemID <= 0 or itemID % 1 ~= 0 then
		return nil
	end

	local _, name, icon = C_ToyBox.GetToyInfo(itemID)
	local toy = O.WowObject("toy", itemID)
	toy.name = name and name ~= "" and name or C_Item.GetItemInfo(itemID)
	toy.texture = icon or C_Item.GetItemIconByID(itemID) or 134400
	return setmetatable(toy, toyMetatable)
end

function Toy:Pickup()
	C_ToyBox.PickupToyBoxItem(self.detail)
end

function Toy:SetBinding(key)
	local name = toyButtons[self.detail]
	if not name then
		-- Keep the secure click target independent of the visible assignment window.
		name = "CyborgMMO_ToyAction" .. self.detail
		local button = CreateFrame("Button", name, UIParent, "SecureActionButtonTemplate")
		button:RegisterForClicks("LeftButtonDown", "LeftButtonUp")
		button:SetAttribute("type", "toy")
		button:SetAttribute("toy", self.detail)
		toyButtons[self.detail] = name
	end
	SetOverrideBindingClick(CyborgMMO_CallbackFactory.Frame, true, key, name, "LeftButton")
end

Core.Objects.RegisterFactory("toy", CreateToy)

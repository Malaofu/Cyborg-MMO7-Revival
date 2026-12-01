local Core = CyborgMMO.Core
local Icons = {}
Core.CallbackIcons = Icons

local cursorFrame
local carriedShortcut

function Icons.ClearPickup()
	if carriedShortcut then
		carriedShortcut = nil
		cursorFrame:UnregisterEvent("GLOBAL_MOUSE_DOWN")
		cursorFrame:Hide()
	end
end

local function UpdatePickup(frame)
	if GetCursorInfo() then
		Icons.ClearPickup()
		return
	end
	local x, y = GetCursorPosition()
	local scale = UIParent:GetEffectiveScale()
	frame:SetPoint("CENTER", UIParent, "BOTTOMLEFT", x / scale, y / scale)
end

function Icons.Pickup(object)
	if not cursorFrame then
		cursorFrame = CreateFrame("Frame", nil, UIParent)
		cursorFrame:SetFrameStrata("TOOLTIP")
		cursorFrame:SetSize(32, 32)
		cursorFrame:EnableMouse(false)
		cursorFrame.icon = cursorFrame:CreateTexture(nil, "ARTWORK")
		cursorFrame.icon:SetAllPoints()
		cursorFrame:SetScript("OnUpdate", UpdatePickup)
		cursorFrame:SetScript("OnEvent", function(_, _, button)
			if button == "RightButton" then
				Icons.ClearPickup()
			end
		end)
	end
	carriedShortcut = object
	cursorFrame.icon:SetTexture(object.texture)
	cursorFrame:RegisterEvent("GLOBAL_MOUSE_DOWN")
	cursorFrame:Show()
	UpdatePickup(cursorFrame)
end

function Icons.TakePickup()
	local object = carriedShortcut
	Icons.ClearPickup()
	return object
end

function Icons.new(button, callbackName)
	button.wowObject = Core.Objects.Create("callback", callbackName)
	button.wowObject:SetTextures(button)
	button:RegisterForDrag("LeftButton", "RightButton")
end

function Icons.OnClick(button)
	button.wowObject:DoAction()
end

function Icons.OnDragStart(button)
	if Core.Rat.Model:CanEdit() then
		Core.UI.Tooltip.Hide(button)
		button.wowObject:Pickup()
	end
end

function Icons.OnDragStop()
	-- WoW has no cursor payload for these shortcuts, so handle the drop here.
	if carriedShortcut and not GetCursorInfo() then
		local controller = Core.Rat.Controller
		local slot = controller:FindHoveredSlot()
		if slot then
			controller:SlotClicked(slot)
		end
	end
end

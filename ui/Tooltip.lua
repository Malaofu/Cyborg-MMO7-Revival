local Tooltip = {}
local Core = CyborgMMO.Core
Core.UI.Tooltip = Tooltip
local Localization = Core.Localization
local strings = Localization.Strings

function Tooltip.ShowLauncherTooltip(owner)
	GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
	GameTooltip:SetText(strings.AddonName)
	GameTooltip:AddLine(strings.LauncherToggle, 1, 1, 1, true)
	GameTooltip:AddLine(strings.LauncherProfile, 0.8, 1, 0.8, true)
	GameTooltip:Show()
end

function Tooltip.ShowSlotTooltip(slot)
	local model = Core.Rat.Model
	local mode, button = model:GetMode(), slot.Id
	local action = model:GetObjectOnButton(button)
	local key = Core.Bindings.GetSlotKey(mode, button)
	local ownerMode, ownerButton = Core.Bindings.GetKeyOwner(key)

	if GameTooltip:IsOwned(slot) then
		GameTooltip:ClearLines()
	else
		GameTooltip:SetOwner(slot, "ANCHOR_RIGHT")
	end
	GameTooltip:SetText(action and Core.Objects.GetDisplayName(action) or strings.EmptySlot, 1, 1, 1, 1, true)
	GameTooltip:AddLine(Localization.FormatBindingTarget(mode, button), 1, 0.82, 0, true)
	GameTooltip:AddLine(strings.ConfiguredKeyFormat:format(key or strings.Unbound), 1, 1, 1, true)
	if ownerMode and (ownerMode ~= mode or ownerButton ~= button) then
		local target = Localization.FormatBindingTarget(ownerMode, ownerButton)
		GameTooltip:AddLine(strings.KeyUsedByFormat:format(target), 1, 0.45, 0.35, true)
	end
	GameTooltip:Show()
end

function Tooltip.ShowShortcutTooltip(button)
	local action = button.wowObject
	GameTooltip:SetOwner(button, "ANCHOR_RIGHT")
	GameTooltip:SetText(Core.Objects.GetDisplayName(action))
	local description = strings[action.descriptionKey]
	if description then
		GameTooltip:AddLine(description, 1, 1, 1, true)
	end
	GameTooltip:Show()
end

function Tooltip.Hide(owner)
	if GameTooltip:IsOwned(owner) then
		GameTooltip:Hide()
	end
end

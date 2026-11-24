local Tooltip = {}
CyborgMMO.Core.UI.Tooltip = Tooltip
local strings = CyborgMMO.Core.Localization.Strings

function Tooltip.ShowLauncherTooltip(owner)
	GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
	GameTooltip:SetText(strings.AddonName)
	GameTooltip:AddLine(strings.LauncherToggle, 1, 1, 1, true)
	GameTooltip:AddLine(strings.LauncherProfile, 0.8, 1, 0.8, true)
	GameTooltip:Show()
end

function Tooltip.HideLauncherTooltip(owner)
	if GameTooltip:IsOwned(owner) then
		GameTooltip:Hide()
	end
end

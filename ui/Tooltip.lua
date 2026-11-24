local Tooltip = {}
CyborgMMO.Core.UI.Tooltip = Tooltip

function Tooltip.ShowLauncherTooltip(owner)
	local strings = CyborgMMO_StringTable
	GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
	GameTooltip:SetText(strings.CyborgMMO_LauncherTooltipTitle)
	GameTooltip:AddLine(strings.CyborgMMO_LauncherTooltipClick, 1, 1, 1, true)
	GameTooltip:AddLine(strings.CyborgMMO_LauncherTooltipProfile, 0.8, 1, 0.8, true)
	GameTooltip:Show()
end

function Tooltip.HideLauncherTooltip(owner)
	if GameTooltip:IsOwned(owner) then
		GameTooltip:Hide()
	end
end

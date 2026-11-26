local Localization = { Locale = GetLocale() }
CyborgMMO.Core.Localization = Localization

function Localization.SetTranslations(strings)
	Localization.Strings = setmetatable(strings, { __index = Localization.Strings })
end

function Localization.FormatBindingTarget(mode, button)
	local strings = Localization.Strings
	local label = button and strings["SlotLabel" .. button] or strings.ModeSwitch
	return strings.RebindTargetFormat:format(label, strings.ModeFormat:format(mode))
end

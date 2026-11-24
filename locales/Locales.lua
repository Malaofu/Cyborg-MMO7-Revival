local Localization = { Locale = GetLocale() }
CyborgMMO.Core.Localization = Localization

function Localization.SetTranslations(strings)
	Localization.Strings = setmetatable(strings, { __index = Localization.Strings })
end

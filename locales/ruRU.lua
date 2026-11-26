-- Original Russian translation by ZamestoTV.
local Localization = CyborgMMO.Core.Localization
if Localization.Locale ~= "ruRU" then
	return
end

Localization.SetTranslations({
	EmptySlot = "Пустая ячейка",
	ConfiguredKeyFormat = "Назначенная клавиша: %s",
	KeyUsedByFormat = "Эта клавиша уже используется для %s.",
	Close = "Закрыть",
	BindPrompt = "Нажмите клавишу или кнопку мыши",
	CurrentBindingFormat = "Текущая привязка: %s",
	Unbound = "Не назначено",
	LauncherToggle = "Нажмите, чтобы открыть или закрыть окно назначения кнопок.",
	LauncherProfile = "Если кнопки мыши не реагируют, проверьте, активен ли профиль WoW в программе настройки мыши.",
	ShowLauncher = "Кнопка Cyborg",
	ShowLauncherHelp = "Показывает кнопку в виде головы Cyborg на экране.",
	LauncherSize = "Размер кнопки Cyborg",
	LauncherSizeHelp = "Изменяет размер кнопки в виде головы Cyborg.",
	ShowMinimapButton = "Кнопка на миникарте",
	ShowMinimapButtonHelp = "Показывает кнопку Cyborg на миникарте.",
	ShowCompartmentButton = "Кнопка в меню модификаций",
	ShowCompartmentButtonHelp = "Показывает кнопку Cyborg в меню модификаций.",
	CloseOnEscape = "Закрывать окно назначений клавишей Esc",
	CloseOnEscapeHelp = "Нажмите Esc, чтобы закрыть окно назначения кнопок.",
	PerSpecBindings = "Назначения по специализациям",
	PerSpecBindingsHelp = "Сохраняет отдельный набор назначений кнопок для каждой специализации.",
	WindowSize = "Размер окна назначений",
	WindowSizeHelp = "Изменяет размер окна назначения кнопок.",
	RebindPage = "Назначение клавиш",
	ModeFormat = "Режим %d",
	ModeSwitch = "Переключение режима",
	RebindTargetFormat = "%s — %s",

	-- Physical mouse controls in assignment slot order.
	SlotLabel1 = "Нажатие колёсика",
	SlotLabel2 = "Кнопка «Вперёд»",
	SlotLabel3 = "Кнопка 2",
	SlotLabel4 = "Переключатель вверх",
	SlotLabel5 = "Точное прицеливание",
	SlotLabel6 = "Переключатель вниз",
	SlotLabel7 = "Переключатель влево",
	SlotLabel8 = "Переключатель вправо",
	SlotLabel9 = "Кнопка 1",
	SlotLabel10 = "Кнопка «Назад»",
	SlotLabel11 = "Кнопка 3",
	SlotLabel12 = "Боковое колёсико против часовой",
	SlotLabel13 = "Боковое колёсико по часовой",
})

local Localization = CyborgMMO.Core.Localization
if Localization.Locale ~= "deDE" then
	return
end

Localization.SetTranslations({
	EmptySlot = "Leerer Platz",
	ConfiguredKeyFormat = "Konfigurierte Taste: %s",
	KeyUsedByFormat = "Diese Taste wird von %s verwendet.",
	Close = "Schließen",
	BindPrompt = "Taste oder Maustaste drücken",
	CurrentBindingFormat = "Aktuelle Belegung: %s",
	Unbound = "Nicht belegt",
	LauncherToggle = "Klicken, um die Tastenbelegung zu öffnen oder zu schließen.",
	LauncherProfile = "Wenn die Maustasten nicht reagieren, prüfe in der Maussoftware, ob das WoW-Profil für deine Maus aktiv ist.",
	ShowLauncher = "Cyborg-Kopf",
	ShowLauncherHelp = "Zeigt den Cyborg-Kopf zum Öffnen der Tastenbelegung an.",
	LauncherSize = "Größe des Cyborg-Kopfs",
	LauncherSizeHelp = "Passt die Größe des Cyborg-Kopfs an.",
	ShowMinimapButton = "Minikartenschaltfläche",
	ShowMinimapButtonHelp = "Zeigt die Cyborg-Schaltfläche an der Minikarte an.",
	ShowCompartmentButton = "Schaltfläche im Addon-Menü",
	ShowCompartmentButtonHelp = "Zeigt die Cyborg-Schaltfläche im Addon-Menü an.",
	CloseOnEscape = "Tastenbelegung mit Esc schließen",
	CloseOnEscapeHelp = "Drücke Esc, um das Fenster für die Tastenbelegung zu schließen.",
	PerSpecBindings = "Belegung pro Spezialisierung",
	PerSpecBindingsHelp = "Speichert eine eigene Tastenbelegung für jede Spezialisierung.",
	WindowSize = "Größe des Belegungsfensters",
	WindowSizeHelp = "Passt die Größe des Fensters für die Tastenbelegung an.",
	RebindPage = "Tastenbelegung",
	ModeFormat = "Modus %d",
	ModeSwitch = "Moduswechsel",
	RebindTargetFormat = "%s — %s",

	-- Physical mouse controls in assignment slot order.
	SlotLabel1 = "Mausradklick",
	SlotLabel2 = "Vorwärtstaste",
	SlotLabel3 = "Taste 2",
	SlotLabel4 = "Steuerkreuz oben",
	SlotLabel5 = "Präzisionszielen",
	SlotLabel6 = "Steuerkreuz unten",
	SlotLabel7 = "Steuerkreuz links",
	SlotLabel8 = "Steuerkreuz rechts",
	SlotLabel9 = "Taste 1",
	SlotLabel10 = "Zurücktaste",
	SlotLabel11 = "Taste 3",
	SlotLabel12 = "Daumenrad gegen den Uhrzeigersinn",
	SlotLabel13 = "Daumenrad im Uhrzeigersinn",
})

local Localization = CyborgMMO.Core.Localization
if Localization.Locale ~= "itIT" then
	return
end

Localization.SetTranslations({
	EmptySlot = "Spazio vuoto",
	ConfiguredKeyFormat = "Tasto configurato: %s",
	KeyUsedByFormat = "Questo tasto è usato da %s.",
	Close = "Chiudi",
	BindPrompt = "Premi un tasto o un pulsante del mouse",
	CurrentBindingFormat = "Assegnazione attuale: %s",
	Unbound = "Non assegnato",
	LauncherToggle = "Clicca per aprire o chiudere la finestra di assegnazione dei pulsanti.",
	LauncherProfile = "Se i pulsanti del mouse non rispondono, verifica che il profilo WoW del mouse sia attivo nel software di configurazione.",
	ShowLauncher = "Pulsante Cyborg",
	ShowLauncherHelp = "Mostra il pulsante a forma di testa Cyborg sullo schermo.",
	LauncherSize = "Dimensioni della testa Cyborg",
	LauncherSizeHelp = "Regola le dimensioni del pulsante a forma di testa Cyborg.",
	ShowMinimapButton = "Pulsante sulla minimappa",
	ShowMinimapButtonHelp = "Mostra il pulsante Cyborg sulla minimappa.",
	ShowCompartmentButton = "Pulsante nel menu degli addon",
	ShowCompartmentButtonHelp = "Mostra il pulsante Cyborg nel menu degli addon.",
	CloseOnEscape = "Chiudi le assegnazioni con Esc",
	CloseOnEscapeHelp = "Premi Esc per chiudere la finestra di assegnazione dei pulsanti.",
	PerSpecBindings = "Assegnazioni per specializzazione",
	PerSpecBindingsHelp = "Mantiene un insieme di assegnazioni dei pulsanti per ogni specializzazione.",
	WindowSize = "Dimensioni della finestra di assegnazione",
	WindowSizeHelp = "Regola le dimensioni della finestra di assegnazione dei pulsanti.",
	RebindPage = "Assegnazione tasti",
	ModeFormat = "Modalità %d",
	ModeSwitch = "Cambio modalità",
	RebindTargetFormat = "%s — %s",

	-- Physical mouse controls in assignment slot order.
	SlotLabel1 = "Clic della rotellina",
	SlotLabel2 = "Pulsante Avanti",
	SlotLabel3 = "Pulsante 2",
	SlotLabel4 = "Selettore direzionale su",
	SlotLabel5 = "Mira di precisione",
	SlotLabel6 = "Selettore direzionale giù",
	SlotLabel7 = "Selettore direzionale a sinistra",
	SlotLabel8 = "Selettore direzionale a destra",
	SlotLabel9 = "Pulsante 1",
	SlotLabel10 = "Pulsante Indietro",
	SlotLabel11 = "Pulsante 3",
	SlotLabel12 = "Rotellina laterale in senso antiorario",
	SlotLabel13 = "Rotellina laterale in senso orario",
})

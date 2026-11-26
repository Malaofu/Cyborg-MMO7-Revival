local Localization = CyborgMMO.Core.Localization
if Localization.Locale ~= "esES" and Localization.Locale ~= "esMX" then
	return
end

Localization.SetTranslations({
	EmptySlot = "Casilla vacía",
	ConfiguredKeyFormat = "Tecla configurada: %s",
	KeyUsedByFormat = "%s usa esta tecla.",
	Close = "Cerrar",
	BindPrompt = "Pulsa una tecla o un botón",
	CurrentBindingFormat = "Asignación actual: %s",
	Unbound = "Sin asignar",
	LauncherToggle = "Haz clic para abrir o cerrar la ventana de asignación de botones.",
	LauncherProfile = "Si los botones no responden, comprueba que el perfil de WoW esté activo en el programa de configuración del dispositivo.",
	ShowLauncher = "Botón con la cabeza de Cyborg",
	ShowLauncherHelp = "Muestra el botón con la cabeza de Cyborg en la pantalla.",
	LauncherSize = "Tamaño de la cabeza de Cyborg",
	LauncherSizeHelp = "Ajusta el tamaño del botón con la cabeza de Cyborg.",
	ShowMinimapButton = "Botón del minimapa",
	ShowMinimapButtonHelp = "Muestra el botón de Cyborg en el minimapa.",
	ShowCompartmentButton = "Botón del menú de accesorios",
	ShowCompartmentButtonHelp = "Muestra el botón de Cyborg en el menú de accesorios.",
	CloseOnEscape = "Cerrar asignaciones con Esc",
	CloseOnEscapeHelp = "Pulsa Esc para cerrar la ventana de asignación de botones.",
	PerSpecBindings = "Asignaciones por especialización",
	PerSpecBindingsHelp = "Guarda un conjunto de asignaciones de botones para cada especialización.",
	WindowSize = "Tamaño de la ventana de asignación",
	WindowSizeHelp = "Ajusta el tamaño de la ventana de asignación de botones.",
	RebindPage = "Asignación de teclas",
	ModeFormat = "Modo %d",
	ModeSwitch = "Cambio de modo",
	RebindTargetFormat = "%s — %s",

	-- Physical mouse controls in assignment slot order.
	SlotLabel1 = "Clic en la rueda",
	SlotLabel2 = "Botón de avance",
	SlotLabel3 = "Botón 2",
	SlotLabel4 = "Control direccional arriba",
	SlotLabel5 = "Puntería de precisión",
	SlotLabel6 = "Control direccional abajo",
	SlotLabel7 = "Control direccional izquierda",
	SlotLabel8 = "Control direccional derecha",
	SlotLabel9 = "Botón 1",
	SlotLabel10 = "Botón de retroceso",
	SlotLabel11 = "Botón 3",
	SlotLabel12 = "Rueda lateral, giro antihorario",
	SlotLabel13 = "Rueda lateral, giro horario",
})

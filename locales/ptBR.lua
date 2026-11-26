local Localization = CyborgMMO.Core.Localization
if Localization.Locale ~= "ptBR" then
	return
end

Localization.SetTranslations({
	EmptySlot = "Espaço vazio",
	ConfiguredKeyFormat = "Tecla configurada: %s",
	KeyUsedByFormat = "Esta tecla é usada por %s.",
	Close = "Fechar",
	BindPrompt = "Pressione uma tecla ou um botão do mouse",
	CurrentBindingFormat = "Atalho atual: %s",
	Unbound = "Sem atalho",
	LauncherToggle = "Clique para abrir ou fechar a janela de configuração dos botões.",
	LauncherProfile = "Se os botões do mouse não responderem, verifique se o perfil do WoW está ativo no software de configuração do mouse.",
	ShowLauncher = "Botão com a cabeça do Cyborg",
	ShowLauncherHelp = "Mostra na tela o botão com a cabeça do Cyborg.",
	LauncherSize = "Tamanho da cabeça do Cyborg",
	LauncherSizeHelp = "Ajusta o tamanho do botão com a cabeça do Cyborg.",
	ShowMinimapButton = "Botão do minimapa",
	ShowMinimapButtonHelp = "Mostra o botão do Cyborg no minimapa.",
	ShowCompartmentButton = "Botão no menu de addons",
	ShowCompartmentButtonHelp = "Mostra o botão do Cyborg no menu de addons.",
	CloseOnEscape = "Fechar a configuração com Esc",
	CloseOnEscapeHelp = "Pressione Esc para fechar a janela de configuração dos botões.",
	PerSpecBindings = "Atalhos por especialização",
	PerSpecBindingsHelp = "Mantém uma configuração de botões para cada especialização.",
	WindowSize = "Tamanho da janela de configuração",
	WindowSizeHelp = "Ajusta o tamanho da janela de configuração dos botões.",
	RebindPage = "Atalhos de teclado",
	ModeFormat = "Modo %d",
	ModeSwitch = "Troca de modo",
	RebindTargetFormat = "%s — %s",

	-- Physical mouse controls in assignment slot order.
	SlotLabel1 = "Clique da roda de rolagem",
	SlotLabel2 = "Botão Avançar",
	SlotLabel3 = "Botão 2",
	SlotLabel4 = "Seletor direcional para cima",
	SlotLabel5 = "Mira de precisão",
	SlotLabel6 = "Seletor direcional para baixo",
	SlotLabel7 = "Seletor direcional à esquerda",
	SlotLabel8 = "Seletor direcional à direita",
	SlotLabel9 = "Botão 1",
	SlotLabel10 = "Botão Voltar",
	SlotLabel11 = "Botão 3",
	SlotLabel12 = "Roda lateral no sentido anti-horário",
	SlotLabel13 = "Roda lateral no sentido horário",
})

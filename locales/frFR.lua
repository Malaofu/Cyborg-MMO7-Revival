local Localization = CyborgMMO.Core.Localization
if Localization.Locale ~= "frFR" then
	return
end

Localization.SetTranslations({
	EmptySlot = "Emplacement vide",
	ConfiguredKeyFormat = "Touche configurée : %s",
	KeyUsedByFormat = "Cette touche est utilisée par %s.",
	Close = "Fermer",
	BindPrompt = "Appuyez sur une touche ou un bouton de la souris",
	CurrentBindingFormat = "Raccourci actuel : %s",
	Unbound = "Non attribué",
	LauncherToggle = "Cliquez pour ouvrir ou fermer la fenêtre d’attribution des boutons.",
	LauncherProfile = "Si les boutons de votre souris ne répondent pas, vérifiez que son profil WoW est actif dans le logiciel de configuration.",
	ShowLauncher = "Bouton Cyborg",
	ShowLauncherHelp = "Affiche la tête Cyborg à l’écran pour ouvrir la fenêtre d’attribution.",
	LauncherSize = "Taille de la tête Cyborg",
	LauncherSizeHelp = "Modifie la taille de la tête Cyborg.",
	ShowMinimapButton = "Bouton de la minicarte",
	ShowMinimapButtonHelp = "Affiche le bouton Cyborg sur la minicarte.",
	ShowCompartmentButton = "Bouton dans le menu des add-ons",
	ShowCompartmentButtonHelp = "Affiche le bouton Cyborg dans le menu des add-ons.",
	CloseOnEscape = "Fermer les attributions avec Échap",
	CloseOnEscapeHelp = "Appuyez sur Échap pour fermer la fenêtre d’attribution des boutons.",
	PerSpecBindings = "Attributions par spécialisation",
	PerSpecBindingsHelp = "Conserve des attributions de boutons distinctes pour chaque spécialisation.",
	WindowSize = "Taille de la fenêtre d’attribution",
	WindowSizeHelp = "Modifie la taille de la fenêtre d’attribution des boutons.",
	RebindPage = "Raccourcis",
	ModeFormat = "Mode %d",
	ModeSwitch = "Changement de mode",
	RebindTargetFormat = "%s — %s",

	-- Physical mouse controls in assignment slot order.
	SlotLabel1 = "Clic de la molette",
	SlotLabel2 = "Bouton Suivant",
	SlotLabel3 = "Bouton 2",
	SlotLabel4 = "Croix directionnelle haut",
	SlotLabel5 = "Visée de précision",
	SlotLabel6 = "Croix directionnelle bas",
	SlotLabel7 = "Croix directionnelle gauche",
	SlotLabel8 = "Croix directionnelle droite",
	SlotLabel9 = "Bouton 1",
	SlotLabel10 = "Bouton Précédent",
	SlotLabel11 = "Bouton 3",
	SlotLabel12 = "Molette latérale, sens antihoraire",
	SlotLabel13 = "Molette latérale, sens horaire",
})

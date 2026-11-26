local Localization = CyborgMMO.Core.Localization
if Localization.Locale ~= "zhTW" then
	return
end

Localization.SetTranslations({
	EmptySlot = "空欄位",
	ConfiguredKeyFormat = "已設定的按鍵：%s",
	KeyUsedByFormat = "此按鍵已由 %s 使用。",
	Close = "關閉",
	BindPrompt = "請按下鍵盤按鍵或滑鼠按鈕",
	CurrentBindingFormat = "目前綁定：%s",
	Unbound = "未綁定",
	LauncherToggle = "點擊以開啟或關閉按鈕配置視窗。",
	LauncherProfile = "如果滑鼠按鈕沒有反應，請在滑鼠設定軟體中確認該滑鼠的《魔獸世界》設定檔已啟用。",
	ShowLauncher = "Cyborg 頭像按鈕",
	ShowLauncherHelp = "在畫面上顯示 Cyborg 頭像按鈕。",
	LauncherSize = "Cyborg 頭像大小",
	LauncherSizeHelp = "調整 Cyborg 頭像按鈕的大小。",
	ShowMinimapButton = "小地圖按鈕",
	ShowMinimapButtonHelp = "在小地圖上顯示 Cyborg 按鈕。",
	ShowCompartmentButton = "插件選單按鈕",
	ShowCompartmentButtonHelp = "在插件選單中顯示 Cyborg 按鈕。",
	CloseOnEscape = "按 Esc 關閉按鈕配置視窗",
	CloseOnEscapeHelp = "按 Esc 鍵關閉按鈕配置視窗。",
	PerSpecBindings = "依專精儲存按鈕配置",
	PerSpecBindingsHelp = "為每個專精儲存一套獨立的按鈕配置。",
	WindowSize = "按鈕配置視窗大小",
	WindowSizeHelp = "調整按鈕配置視窗的大小。",
	RebindPage = "按鍵綁定",
	ModeFormat = "模式 %d",
	ModeSwitch = "模式切換",
	RebindTargetFormat = "%s（%s）",

	-- Physical mouse controls in assignment slot order.
	SlotLabel1 = "按下滾輪",
	SlotLabel2 = "前進按鈕",
	SlotLabel3 = "按鈕 2",
	SlotLabel4 = "方向開關：上",
	SlotLabel5 = "精準瞄準",
	SlotLabel6 = "方向開關：下",
	SlotLabel7 = "方向開關：左",
	SlotLabel8 = "方向開關：右",
	SlotLabel9 = "按鈕 1",
	SlotLabel10 = "後退按鈕",
	SlotLabel11 = "按鈕 3",
	SlotLabel12 = "拇指滾輪：逆時針",
	SlotLabel13 = "拇指滾輪：順時針",
})

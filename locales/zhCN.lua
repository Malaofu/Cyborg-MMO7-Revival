local Localization = CyborgMMO.Core.Localization
if Localization.Locale ~= "zhCN" then
	return
end

Localization.SetTranslations({
	EmptySlot = "空栏位",
	ConfiguredKeyFormat = "已配置的按键：%s",
	KeyUsedByFormat = "此按键已由 %s 使用。",
	Close = "关闭",
	BindPrompt = "请按下键盘或鼠标按键",
	CurrentBindingFormat = "当前绑定：%s",
	Unbound = "未绑定",
	LauncherToggle = "点击打开或关闭按键分配窗口。",
	LauncherProfile = "如果鼠标按键无响应，请在鼠标配置软件中确认该鼠标的魔兽世界配置文件已启用。",
	ShowLauncher = "Cyborg 头像按钮",
	ShowLauncherHelp = "在屏幕上显示 Cyborg 头像按钮。",
	LauncherSize = "Cyborg 头像大小",
	LauncherSizeHelp = "调整 Cyborg 头像按钮的大小。",
	ShowMinimapButton = "小地图按钮",
	ShowMinimapButtonHelp = "在小地图上显示 Cyborg 按钮。",
	ShowCompartmentButton = "插件菜单按钮",
	ShowCompartmentButtonHelp = "在插件菜单中显示 Cyborg 按钮。",
	CloseOnEscape = "按 Esc 关闭按键分配窗口",
	CloseOnEscapeHelp = "按 Esc 键关闭按键分配窗口。",
	PerSpecBindings = "按专精保存按键分配",
	PerSpecBindingsHelp = "为每个专精保存一套独立的按键分配。",
	WindowSize = "按键分配窗口大小",
	WindowSizeHelp = "调整按键分配窗口的大小。",
	RebindPage = "按键绑定",
	ModeFormat = "模式 %d",
	ModeSwitch = "模式切换",
	RebindTargetFormat = "%s（%s）",

	-- Physical mouse controls in assignment slot order.
	SlotLabel1 = "按下滚轮",
	SlotLabel2 = "前进键",
	SlotLabel3 = "按键 2",
	SlotLabel4 = "方向开关：上",
	SlotLabel5 = "精确瞄准",
	SlotLabel6 = "方向开关：下",
	SlotLabel7 = "方向开关：左",
	SlotLabel8 = "方向开关：右",
	SlotLabel9 = "按键 1",
	SlotLabel10 = "后退键",
	SlotLabel11 = "按键 3",
	SlotLabel12 = "拇指滚轮：逆时针",
	SlotLabel13 = "拇指滚轮：顺时针",
})

local Localization = CyborgMMO.Core.Localization
if Localization.Locale ~= "koKR" then
	return
end

Localization.SetTranslations({
	EmptySlot = "빈 슬롯",
	ConfiguredKeyFormat = "설정된 키: %s",
	KeyUsedByFormat = "%s에 이미 지정된 키입니다.",
	Close = "닫기",
	BindPrompt = "키나 마우스 버튼을 누르세요",
	CurrentBindingFormat = "현재 단축키: %s",
	Unbound = "미지정",
	LauncherToggle = "클릭하여 버튼 지정 창을 열거나 닫습니다.",
	LauncherProfile = "마우스 버튼이 작동하지 않으면 마우스 설정 프로그램에서 해당 마우스의 WoW 프로필이 활성화되어 있는지 확인하세요.",
	ShowLauncher = "사이보그 머리 버튼",
	ShowLauncherHelp = "화면에 사이보그 머리 모양 버튼을 표시합니다.",
	LauncherSize = "사이보그 머리 크기",
	LauncherSizeHelp = "사이보그 머리 모양 버튼의 크기를 조절합니다.",
	ShowMinimapButton = "미니맵 버튼",
	ShowMinimapButtonHelp = "미니맵에 사이보그 버튼을 표시합니다.",
	ShowCompartmentButton = "애드온 메뉴 버튼",
	ShowCompartmentButtonHelp = "애드온 메뉴에 사이보그 버튼을 표시합니다.",
	CloseOnEscape = "Esc로 버튼 지정 창 닫기",
	CloseOnEscapeHelp = "Esc 키를 눌러 버튼 지정 창을 닫습니다.",
	PerSpecBindings = "전문화별 버튼 지정",
	PerSpecBindingsHelp = "전문화마다 별도의 버튼 지정을 저장합니다.",
	WindowSize = "버튼 지정 창 크기",
	WindowSizeHelp = "버튼 지정 창의 크기를 조절합니다.",
	RebindPage = "단축키 설정",
	ModeFormat = "모드 %d",
	ModeSwitch = "모드 전환",
	RebindTargetFormat = "%s — %s",

	-- Physical mouse controls in assignment slot order.
	SlotLabel1 = "스크롤 휠 클릭",
	SlotLabel2 = "앞으로 버튼",
	SlotLabel3 = "버튼 2",
	SlotLabel4 = "방향 스위치 위",
	SlotLabel5 = "정밀 조준",
	SlotLabel6 = "방향 스위치 아래",
	SlotLabel7 = "방향 스위치 왼쪽",
	SlotLabel8 = "방향 스위치 오른쪽",
	SlotLabel9 = "버튼 1",
	SlotLabel10 = "뒤로 버튼",
	SlotLabel11 = "버튼 3",
	SlotLabel12 = "엄지 휠 반시계 방향",
	SlotLabel13 = "엄지 휠 시계 방향",
})

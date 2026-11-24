local Core = CyborgMMO.Core
local strings = Core.Localization.Strings
local Dialog = {}
Core.UI.BindingDialog = Dialog

local mouseButtons = {
	LeftButton = "BUTTON1",
	RightButton = "BUTTON2",
	MiddleButton = "BUTTON3",
}

function Dialog.OnKeyDown(keyOrButton)
	if keyOrButton == "ESCAPE" then
		Dialog.Frame:Hide()
		return
	end

	if GetBindingFromClick(keyOrButton) == "SCREENSHOT" then
		RunBinding("SCREENSHOT")
		return
	end

	local keyPressed = keyOrButton
	if keyPressed == "UNKNOWN" then
		return
	end

	local buttonNumber = tonumber(keyPressed:match("^Button(%d+)$"))
	if buttonNumber and buttonNumber >= 4 and buttonNumber <= 31 then
		keyPressed = "BUTTON" .. buttonNumber
	else
		keyPressed = mouseButtons[keyPressed] or keyPressed
	end

	if keyPressed == "LSHIFT" or keyPressed == "RSHIFT" or keyPressed == "LCTRL" or
		keyPressed == "RCTRL" or keyPressed == "LALT" or keyPressed == "RALT" then
		return
	end

	if IsShiftKeyDown() then
		keyPressed = "SHIFT-" .. keyPressed
	end
	if IsControlKeyDown() then
		keyPressed = "CTRL-" .. keyPressed
	end
	if IsAltKeyDown() then
		keyPressed = "ALT-" .. keyPressed
	end

	if keyPressed == "BUTTON1" or keyPressed == "BUTTON2" then
		return
	end

	Core.UI.Rebind.SetNewKeybind(keyPressed)
end

local function Initialize()
	local frame = CreateFrame("Button", "CyborgMMO_BindingFrame", UIParent, "BackdropTemplate")
	Dialog.Frame = frame
	frame:SetBackdrop({
		bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
		edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
		tile = true,
		tileSize = 32,
		edgeSize = 32,
		insets = { left = 11, right = 12, top = 12, bottom = 11 },
	})
	frame:SetSize(400, 200)
	frame:SetPoint("CENTER")
	frame:SetFrameStrata("DIALOG")
	frame:SetMovable(true)
	frame:EnableMouse(true)
	frame:EnableMouseWheel(true)
	frame:EnableKeyboard(true)
	frame:RegisterForClicks("AnyUp")
	frame:Hide()

	local header = frame:CreateTexture(nil, "ARTWORK")
	header:SetTexture("Interface\\DialogFrame\\UI-DialogBox-Header")
	header:SetSize(500, 64)
	header:SetPoint("TOP", 0, 12)

	local headerText = frame:CreateFontString("CyborgMMO_BindingFrameHeaderText", "ARTWORK", "GameFontNormal")
	headerText:SetSize(500, 13)
	headerText:SetPoint("TOP", header, "TOP", 0, -13)
	headerText:SetText(strings.BindPrompt)

	local buttonName = frame:CreateFontString("CyborgMMO_BindingFrameButtonName", "ARTWORK", "GameFontNormalLarge")
	Dialog.ButtonName = buttonName
	buttonName:SetPoint("CENTER", frame, "CENTER", 0, 32)
	buttonName:SetWidth(360)

	local keyText = frame:CreateFontString("CyborgMMO_BindingFrameKey", "ARTWORK", "GameFontNormalLarge")
	Dialog.Key = keyText
	keyText:SetPoint("CENTER", frame, "CENTER", 0, -16)

	local closeButton = CreateFrame("Button", "CyborgMMO_BindingFrameCloseButton", frame, "UIPanelCloseButton")
	closeButton:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -3, -3)

	local exitButton = CreateFrame("Button", "CyborgMMO_BindingFrameExitButton", frame, "UIPanelButtonTemplate")
	exitButton:SetSize(80, 26)
	exitButton:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -12, 12)
	exitButton:SetText(strings.Close)
	exitButton:SetScript("OnClick", function() frame:Hide() end)

	frame:SetScript("OnKeyDown", function(_, key)
		Dialog.OnKeyDown(key)
	end)
	frame:SetScript("OnMouseWheel", function(_, delta)
		if delta > 0 then
			Dialog.OnKeyDown("MOUSEWHEELUP")
		else
			Dialog.OnKeyDown("MOUSEWHEELDOWN")
		end
	end)
	frame:SetScript("OnClick", function(_, button)
		Dialog.OnKeyDown(button)
	end)
	frame:SetScript("OnHide", function()
		Core.UI.Rebind.ClearTarget()
	end)
end

Initialize()

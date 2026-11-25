local Constants = CyborgMMO.Constants
local Core = CyborgMMO.Core
local Globals = Core.Globals
local strings = Core.Localization.Strings
local Rebind = {}
Core.UI.Rebind = Rebind

local KEY_COLUMN_LEFT = 135
local KEY_COLUMN_WIDTH = 145
local actionButtons, modeButtons = {}, {}
local target

local function ShowBindingDialog(button, getKeys, index, title)
	target = { button = button, getKeys = getKeys, index = index, title = title }
	local dialog = Core.UI.BindingDialog
	dialog.ButtonName:SetText(title)
	dialog.Key:SetText(strings.CurrentBindingFormat:format(getKeys()[index] or strings.Unbound))
	dialog.Frame:Show()
end

local function CreateBindingButton(row, mode, name, getKeys, index, label)
	local button = CreateFrame("Button", name, row, "UIPanelButtonTemplate")
	button:SetSize(KEY_COLUMN_WIDTH, 28)
	button:SetPoint("TOPLEFT", KEY_COLUMN_LEFT + (mode - 1) * KEY_COLUMN_WIDTH, 0)
	button:SetScript("OnClick", function()
		local title = strings.RebindTargetFormat:format(label, strings.ModeFormat:format(mode))
		ShowBindingDialog(button, getKeys, index, title)
	end)
	return button
end

local function CreateRow(panel, name, label, previousRow, spacing)
	local row = CreateFrame("Frame", name, panel)
	row:SetSize(160, 28)
	if previousRow then
		row:SetPoint("TOPLEFT", previousRow, "BOTTOMLEFT", 0, -spacing)
	else
		row:SetPoint("TOPLEFT", 0, -40)
	end
	local text = row:CreateFontString(nil, "ARTWORK", "GameFontNormal")
	text:SetPoint("LEFT", 0, 0)
	text:SetSize(128, 28)
	text:SetJustifyH("LEFT")
	text:SetWordWrap(true)
	text:SetText(label)
	return row
end

local function Initialize()
	local panelName = "CyborgMMO_OptionSubPageRebind"
	local panel = CreateFrame("Frame", panelName, UIParent, "BackdropTemplate")
	panel:SetPoint("TOPLEFT", 15, -15)
	panel.name = strings.RebindPage

	local title = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
	title:SetPoint("TOPLEFT", 0, 0)
	title:SetText(panel.name)

	for mode = 1, Constants.RAT_MODES do
		local heading = panel:CreateFontString(nil, "ARTWORK", "GameFontNormal")
		local columnCenter = KEY_COLUMN_LEFT + (mode - 0.5) * KEY_COLUMN_WIDTH
		heading:SetPoint("TOP", panel, "TOPLEFT", columnCenter, -28)
		heading:SetText(strings.ModeFormat:format(mode))
	end

	local previousRow
	for button = 1, Constants.RAT_BUTTONS do
		local rowID = string.format("%X", button)
		local rowName = panelName .. "MouseRow" .. rowID
		local label = strings["SlotLabel" .. button]
		local row = CreateRow(panel, rowName, label, previousRow, 2)
		for mode = 1, Constants.RAT_MODES do
			local index = Core.Bindings.GetButtonIndex(mode, button)
			actionButtons[index] = CreateBindingButton(row, mode, rowName .. "Mode" .. mode,
				Globals.GetProfileKeyBindings, index, label)
		end
		previousRow = row
	end

	local modeRowName = panelName .. "MouseMode"
	local modeLabel = strings.ModeSwitch
	local modeRow = CreateRow(panel, modeRowName, modeLabel, previousRow, 30)
	for mode = 1, Constants.RAT_MODES do
		modeButtons[mode] = CreateBindingButton(modeRow, mode, modeRowName .. mode,
			Globals.GetProfileModeKeyBindings, mode, modeLabel)
	end

	local category = Settings.RegisterCanvasLayoutSubcategory(CyborgMMO_OptionPage.Category, panel, panel.name)
	Settings.RegisterAddOnCategory(category)
end

function Rebind.RefreshBindingLabels()
	local actionKeys = Globals.GetProfileKeyBindings()
	local modeKeys = Globals.GetProfileModeKeyBindings()
	for index, button in ipairs(actionButtons) do
		button:SetText(actionKeys[index])
	end
	for mode, button in ipairs(modeButtons) do
		button:SetText(modeKeys[mode])
	end
end

function Rebind.ClearTarget()
	target = nil
end

function Rebind.SetNewKeybind(key)
	local selection = target
	if not selection then
		return
	end
	local keys = selection.getKeys()
	local previous = keys[selection.index]
	if previous == key then
		Core.UI.BindingDialog.Frame:Hide()
		return
	end
	keys[selection.index] = key
	selection.button:SetText(key)
	Core.UI.BindingDialog.Frame:Hide()
	Core.Events.RequestBindingReload()
	Core.Debug.Log(("Changed key for %s from %s to %s"):format(selection.title, previous or strings.Unbound, key))
end

Initialize()

local Constants = CyborgMMO.Constants
local Core = CyborgMMO.Core
local Globals = Core.Globals
local strings = CyborgMMO_StringTable
local Rebind = {}
Core.UI.Rebind = Rebind

local actionButtons, modeButtons = {}, {}
local target

local function ShowBindingDialog(button, getKeys, index, title)
	target = { button = button, getKeys = getKeys, index = index }
	local dialog = Core.UI.BindingDialog
	dialog.ButtonName:SetText(title)
	dialog.Key:SetText(strings.CyborgMMO_CurrentBinding .. " " .. (getKeys()[index] or ""))
	dialog.Frame:Show()
end

local function CreateBindingButton(row, mode, name, getKeys, index, label)
	local button = CreateFrame("Button", name, row, "UIPanelButtonTemplate")
	button:SetSize(145, 28)
	button:SetPoint("TOPLEFT", 135 + (mode - 1) * 145, 0)
	button:SetScript("OnClick", function()
		ShowBindingDialog(button, getKeys, index, label .. " Mode " .. mode)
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
	text:SetPoint("TOPLEFT", 0, -10)
	text:SetText(label)
	return row
end

local function Initialize()
	local panelName = "CyborgMMO_OptionSubPageRebind"
	local panel = CreateFrame("Frame", panelName, UIParent, "BackdropTemplate")
	panel:SetPoint("TOPLEFT", 15, -15)
	panel.name = strings.CyborgMMO_OptionPageRebindTitle

	local title = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
	title:SetPoint("TOPLEFT", 0, 0)
	title:SetText(panel.name)

	for mode = 1, Constants.RAT_MODES do
		local heading = panel:CreateFontString(nil, "ARTWORK", "GameFontNormal")
		heading:SetPoint("TOPLEFT", 147 + (mode - 1) * 135, -28)
		heading:SetText(strings["CyborgMMO_OptionPageRebindMode" .. mode])
	end

	local previousRow
	for button = 1, Constants.RAT_BUTTONS do
		local rowID = string.format("%X", button)
		local rowName = panelName .. "MouseRow" .. rowID
		local label = strings["CyborgMMO_OptionPageRebindMouseRow" .. rowID .. "Name"]
		local row = CreateRow(panel, rowName, label, previousRow, 2)
		for mode = 1, Constants.RAT_MODES do
			local index = Core.Bindings.GetButtonIndex(mode, button)
			actionButtons[index] = CreateBindingButton(row, mode, rowName .. "Mode" .. mode,
				Globals.GetProfileKeyBindings, index, label)
		end
		previousRow = row
	end

	local modeRowName = panelName .. "MouseMode"
	local modeLabel = strings.CyborgMMO_OptionPageRebindMouseModeName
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
	if not target then
		return
	end
	local keys = target.getKeys()
	keys[target.index] = key
	target.button:SetText(key)
	Core.UI.BindingDialog.Frame:Hide()
	Core.Events.RequestBindingReload()
end

Initialize()

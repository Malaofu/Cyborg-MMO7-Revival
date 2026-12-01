--~ Warcraft Plugin for Cyborg MMO7
--~ Filename: ui/MainPage.lua
--~ Description: Main frame wiring and page visibility controls

local MAIN_PAGE_CALLBACK_SUFFIXES = {
	"CharacterPage",
	"Inventory",
	"Spellbook",
	"Macros",
	"Achievement",
	"QuestLog",
	"Map",
}
local Core = CyborgMMO.Core
Core.UI = Core.UI or {}
Core.UI.Main = Core.UI.Main or {}
local FrameLookup = Core.UI.FrameLookup
local Frames = Core.UI.Frames

local function BindMainPageButtons(mainPage)
	for _, suffix in ipairs(MAIN_PAGE_CALLBACK_SUFFIXES) do
		local button = FrameLookup.GetNamedChild(mainPage, suffix)
		if button then
			Core.CallbackIcons.new(button, suffix)
			if not CyborgMMO_CallbackFactory:ConfigurePanelButton(button, suffix) then
				button:SetScript("OnClick", Core.CallbackIcons.OnClick)
			end
			button:SetScript("OnDragStart", Core.CallbackIcons.OnDragStart)
			button:SetScript("OnDragStop", Core.CallbackIcons.OnDragStop)
			button:SetScript("OnEnter", Core.UI.Tooltip.ShowShortcutTooltip)
			button:SetScript("OnLeave", Core.UI.Tooltip.Hide)
			button:SetScript("OnHide", Core.UI.Tooltip.Hide)
		end
	end

	local closeButton = FrameLookup.GetNamedChild(mainPage, "CloseButton")
	if closeButton then
		closeButton:SetScript("OnClick", Core.UI.Main.Close)
	end
end

local function MainPageOnDragStart(self)
	self:StartMoving()
	self.isMoving = true
end

local function MainPageOnDragStop(self)
	self:StopMovingOrSizing()
	self.isMoving = false
end

local function MainPageOnEvent(self, event, ...)
	Core.Events.Dispatch(event, ...)
end

local function MainPageOnShow(self)
	if InCombatLockdown() then
		return
	end
	-- Blizzard's micro-menu handlers may not exist during our XML OnLoad.
	for _, suffix in ipairs(MAIN_PAGE_CALLBACK_SUFFIXES) do
		local button = FrameLookup.GetNamedChild(self, suffix)
		if button then
			CyborgMMO_CallbackFactory:ConfigurePanelButton(button, suffix)
		end
	end
end

function Core.UI.Main.OnLoad(self)
	Frames.SetMainPage(self)
	BindMainPageButtons(self)
	Core.Events.Loaded()
	self:RegisterForDrag("LeftButton", "RightButton")
	self:SetScript("OnDragStart", MainPageOnDragStart)
	self:SetScript("OnDragStop", MainPageOnDragStop)
	self:SetScript("OnEvent", MainPageOnEvent)
	self:SetScript("OnShow", MainPageOnShow)
	self:SetScript("OnHide", Core.CallbackIcons.ClearPickup)
end

function Core.UI.Main.SetCloseOnEscape(enabled)
	local settings = Core.Runtime.settings
	local mainPage = Frames.GetMainPage()
	if not settings or not mainPage then
		return
	end

	settings.CloseOnEscape = enabled
	local name = mainPage:GetName()
	for index, registeredName in ipairs(UISpecialFrames) do
		if registeredName == name then
			if not enabled then
				table.remove(UISpecialFrames, index)
			end
			return
		end
	end
	if enabled then
		table.insert(UISpecialFrames, name)
	end
end

function Core.UI.Main.Close()
	local mainPage = Frames.GetMainPage()
	if mainPage then
		mainPage:Hide()
	end
end

function Core.UI.Main.Open()
	local mainPage = Frames.GetMainPage()
	local quickPage = Frames.GetRatQuickPage()
	if mainPage then
		mainPage:Show()
	end
	if quickPage then
		quickPage:Hide()
	end
end

function Core.UI.Main.IsOpen()
	local mainPage = Frames.GetMainPage()
	return mainPage and mainPage:IsVisible() or false
end

function Core.UI.Main.Toggle()
	if Core.UI.Main.IsOpen() then
		Core.UI.Main.Close()
	else
		Core.UI.Main.Open()
	end
end

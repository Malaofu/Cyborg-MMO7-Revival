--~ Warcraft Plugin for Cyborg MMO7
--~ Filename: RatPageController.lua
--~ Description: Controller logic for the RatPage
--~ Copyright (C) 2012 Mad Catz Inc.
--~ Author: Christopher Hooks

--~ This program is free software; you can redistribute it and/or
--~ modify it under the terms of the GNU General Public License
--~ as published by the Free Software Foundation; either version 2
--~ of the License, or (at your option) any later version.

--~ This program is distributed in the hope that it will be useful,
--~ but WITHOUT ANY WARRANTY; without even the implied warranty of
--~ MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
--~ GNU General Public License for more details.

--~ You should have received a copy of the GNU General Public License
--~ along with this program; if not, write to the Free Software
--~ Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA  02110-1301, USA.

------------------------------------------------------------------------------

local RatPageController_methods = {}
local RatPageController_mt = {__index=RatPageController_methods}

local function RatPageController()
	local self = {}
	setmetatable(self, RatPageController_mt)
	return self
end

local Constants = CyborgMMO.Constants
local Core = CyborgMMO.Core
Core.Rat = Core.Rat or {}

local pendingMountID

if C_MountJournal and C_MountJournal.Pickup and C_MountJournal.GetDisplayedMountInfo then
	hooksecurefunc(C_MountJournal, "Pickup", function(index)
		if index == 0 then
			pendingMountID = Constants.RANDOM_MOUNT_ID
		else
			pendingMountID = select(12, C_MountJournal.GetDisplayedMountInfo(index))
		end
	end)
end

local function IsFrameHovered(frame)
	if frame and frame.IsMouseOver then
		return frame:IsMouseOver()
	end
	return MouseIsOver and MouseIsOver(frame)
end

local CursorObjectFactories = {
	item = function(a)
		return Core.Objects.Create("item", a)
	end,
	toy = function(itemID)
		return Core.Objects.Create("toy", itemID)
	end,
	spell = function(_, _, c)
		return Core.Objects.Create("spell", c)
	end,
	macro = function(a)
		local name = GetMacroInfo(a)
		return Core.Objects.Create("macro", name)
	end,
	battlepet = function(a)
		return Core.Objects.Create("battlepet", a)
	end,
	mount = function(a)
		return Core.Objects.Create("mount", a)
	end,
	companion = function(a, b)
		if b == "MOUNT" then
			return pendingMountID and Core.Objects.Create("mount", pendingMountID)
		end
		return nil
	end,
	equipmentset = function(a)
		return Core.Objects.Create("equipmentset", a)
	end,
}

function RatPageController_methods:SlotClicked(slot)
	local model = Core.Rat.Model
	if not model:CanEdit() then
		return
	end

	local object, cursorType = self:GetCursorObject()
	if cursorType and not object then
		return
	end

	local slotObject = model:GetObjectOnButton(slot.Id)
	model:SetObjectOnButton(slot.Id, model:GetMode(), object)

	if slotObject then
		slotObject:Pickup()
	end
end

function RatPageController_methods:ModeClicked(mode)
	Core.Debug.Log("Setting mode "..tostring(mode.Id))
	Core.Rat.Model:SetMode(mode.Id)
end

function RatPageController_methods:FindHoveredSlot()
	local observers = Core.Rat.Model:GetAllObservers()
	for i = 1, #observers do
		local view = observers[i]
		if view._isClickable and view:IsVisible() and IsFrameHovered(view) then
			return view
		end
	end
	return nil
end

function RatPageController_methods:GetCursorObject()
	local cursorType, a, b, c = GetCursorInfo()
	local factory = CursorObjectFactories[cursorType]
	local object = factory and factory(a, b, c)
	if object then
		ClearCursor()
		pendingMountID = nil
	elseif cursorType ~= "companion" then
		pendingMountID = nil
	end
	return object, cursorType
end

function RatPageController_methods:CallbackDropped(callbackObject)
	local slot = self:FindHoveredSlot()
	if slot then
		local model = Core.Rat.Model
		model:SetObjectOnButton(slot.Id, model:GetMode(), callbackObject.wowObject)
	end
end

------------------------------------------------------------------------------

Core.Rat.Controller = RatPageController()

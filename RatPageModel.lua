--~ Warcraft Plugin for Cyborg MMO7
--~ Filename: RatPageModel.lua
--~ Description: Code model of the MMO7 mouse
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
-- Constants --

local Constants = CyborgMMO.Constants

local Core = CyborgMMO.Core
Core.Rat = Core.Rat or {}

------------------------------------------------------------------------------

local RatPageModel_methods = {}
local RatPageModel_mt = {__index=RatPageModel_methods}

local function RatPageModel()
	local self = {}
	self.mode = 1
	self.observers = {}
	self.objects = {}

	for mode = 1, Constants.RAT_MODES do
		self.objects[mode] = {}
	end

	setmetatable(self, RatPageModel_mt)

	return self
end

function RatPageModel_methods:LoadData()
	self.specIndex = Core.GetCurrentSpecIndex()
	local data = Core.Storage.GetRatSaveData(self.specIndex)
	for mode = 1, Constants.RAT_MODES do
		local savedMode = data and data[mode]
		local objects = self.objects[mode]
		for button = 1, Constants.RAT_BUTTONS do
			local saved = type(savedMode) == "table" and savedMode[button]
			if type(saved) == "table" then
				objects[button] = Core.Objects.Create(saved.type, saved.detail, saved.subdetail)
			else
				objects[button] = nil
			end
		end
	end
	Core.Bindings.Apply(self.objects)
	self:RefreshObservers()
end

function RatPageModel_methods:SetMode(mode)
	self.mode = mode
	Core.UI.MouseModeChange(mode)
	self:RefreshObservers()
end

function RatPageModel_methods:GetMode()
	return self.mode
end

function RatPageModel_methods:GetObjectOnButton(button)
	return self.objects[self.mode][button]
end

function RatPageModel_methods:CanEdit()
	return Core.Runtime.bindingsLoaded and not InCombatLockdown()
end

function RatPageModel_methods:SetObjectOnButton(button, mode, object)
	if not self:CanEdit() then
		return
	end
	local previous = self.objects[mode][button]
	if Core.Objects.SameAction(previous, object) then
		return
	end
	self.objects[mode][button] = object
	Core.Storage.SaveSlot(self.specIndex, mode, button, object and object:SaveData())
	Core.Bindings.Apply(self.objects)
	self:RefreshObservers()
	Core.Debug.LogAssignment(mode, button, previous, object)
end

function RatPageModel_methods:AddObserver(view)
	table.insert(self.observers, view)
end

function RatPageModel_methods:GetAllObservers()
	return self.observers
end

function RatPageModel_methods:RefreshObservers()
	for i = 1, #self.observers do
		self.observers[i].Update(self.objects, self.mode)
	end
end

------------------------------------------------------------------------------

Core.Rat.Model = RatPageModel()

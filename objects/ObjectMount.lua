--~ Warcraft Plugin for Cyborg MMO7
--~ Filename: objects/ObjectMount.lua
--~ Description: Mount-backed object model

local O = CyborgMMO_ObjectInternals
local Constants = CyborgMMO.Constants

local function GetMountIndexByID(mountID)
	if C_MountJournal.GetDisplayedMountInfo then
		local numMounts = C_MountJournal.GetNumDisplayedMounts and C_MountJournal.GetNumDisplayedMounts() or C_MountJournal.GetNumMounts()
		for index = 1, numMounts do
			local displayedMountID = select(12, C_MountJournal.GetDisplayedMountInfo(index))
			if displayedMountID == mountID then
				return index
			end
		end
	end

	return nil
end

local WowMount_methods = setmetatable({}, {__index = O.WowObject_methods})
local WowMount_mt = {__index = WowMount_methods}

local function WowMount(mountID)
	if not C_MountJournal or type(mountID) ~= "number" then
		return nil
	end

	local name, texture
	if mountID == Constants.RANDOM_MOUNT_ID then
		name = MOUNT_JOURNAL_SUMMON_RANDOM_FAVORITE_MOUNT or "Random Favorite Mount"
		texture = "Interface/ICONS/ACHIEVEMENT_GUILDPERK_MOUNTUP"
	else
		local mountName, _, mountIcon = C_MountJournal.GetMountInfoByID(mountID)
		name, texture = mountName, mountIcon
	end
	if not texture then
		return nil
	end

	local self = O.WowObject("mount", mountID)
	self.name = name
	self.mountID = mountID
	self.texture = texture
	setmetatable(self, WowMount_mt)
	return self
end

function WowMount_methods:DoAction()
	C_MountJournal.SummonByID(self.mountID)
end

function WowMount_methods:Pickup()
	local mountIndex = self.mountID == Constants.RANDOM_MOUNT_ID and 0 or GetMountIndexByID(self.mountID)
	if not mountIndex then
		return
	end

	return C_MountJournal.Pickup(mountIndex)
end

function WowMount_methods:SetBinding(key)
	O.SetClickBindingWithCallback(key, function()
		self:DoAction()
	end)
end

CyborgMMO.Core.Objects.RegisterFactory("mount", WowMount)

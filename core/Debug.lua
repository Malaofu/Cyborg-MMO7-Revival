--~ Warcraft Plugin for Cyborg MMO7
--~ Filename: core/Debug.lua
--~ Description: Debug chat frame lookup and logging helper

CyborgMMO.Core = CyborgMMO.Core or {}
local Core = CyborgMMO.Core
Core.Debug = Core.Debug or {}

function Core.Debug.GetFrame()
	for i = 1, NUM_CHAT_WINDOWS do
		local windowName = GetChatWindowInfo(i)
		if windowName == "Debug" then
			return _G["ChatFrame" .. i]
		end
	end
end

local log_prefix = "|cffff6666" .. "CyborgMMO Revival" .. "|r:"

function Core.Debug.Log(...)
	local debugframe = Core.Debug.GetFrame()
	if debugframe then
		local t = { log_prefix, ... }
		for i = 1, select("#", ...) + 1 do
			t[i] = tostring(t[i])
		end
		debugframe:AddMessage(table.concat(t, " "))
	end
end

local function DescribeSlot(mode, button)
	local strings = Core.Localization.Strings
	local label = button and strings["SlotLabel" .. button] or strings.ModeSwitch
	return strings.RebindTargetFormat:format(label, strings.ModeFormat:format(mode))
end

local function DescribeAction(object)
	local name = object.name or object.bindingName
	if name and name ~= "" then
		return name
	end
	return ("%s (%s)"):format(object.type, tostring(object.detail))
end

function Core.Debug.LogAssignment(mode, button, previous, object)
	local key = Core.Bindings.GetSlotKey(mode, button)
	local ownerMode, ownerButton = Core.Bindings.GetKeyOwner(key)
	local target = DescribeSlot(mode, button)
	local message
	if not object then
		message = ("Removed %s from %s"):format(DescribeAction(previous), target)
	elseif previous then
		message = ("Replaced %s with %s on %s"):format(DescribeAction(previous), DescribeAction(object), target)
	else
		local verb = ownerMode == mode and ownerButton == button and "Bound" or "Assigned"
		message = ("%s %s to %s"):format(verb, DescribeAction(object), target)
	end

	if object and ownerMode and (ownerMode ~= mode or ownerButton ~= button) then
		Core.Debug.Log(("%s (%s is used by %s)"):format(message, key, DescribeSlot(ownerMode, ownerButton)))
	else
		Core.Debug.Log(("%s (%s)"):format(message, key or Core.Localization.Strings.Unbound))
	end
end

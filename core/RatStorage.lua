local Core = CyborgMMO.Core
local Globals = Core.Globals
local Storage = {}
Core.Storage = Storage

function Storage.GetRatSaveData(specIndex)
	assert(Core.Runtime.varsLoaded)
	local ratData = Globals.GetSaveData().Rat
	local specData = type(ratData) == "table" and ratData[specIndex]
	return type(specData) == "table" and specData or nil
end

function Storage.SaveSlot(specIndex, mode, button, data)
	local specData = Storage.GetRatSaveData(specIndex)
	if not specData then
		local saved = Globals.GetSaveData()
		if type(saved.Rat) ~= "table" then
			saved.Rat = {}
		end
		specData = {}
		saved.Rat[specIndex] = specData
	end
	if type(specData[mode]) ~= "table" then
		specData[mode] = {}
	end
	specData[mode][button] = data
end

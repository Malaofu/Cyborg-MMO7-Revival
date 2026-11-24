local Constants = CyborgMMO.Constants
local Core = CyborgMMO.Core
local SaveData = {}
Core.SaveData = SaveData

local function VisitSlots(specData, visit)
	if type(specData) ~= "table" then
		return
	end
	for mode = 1, Constants.RAT_MODES do
		local modeData = specData[mode]
		if type(modeData) == "table" then
			for button = 1, Constants.RAT_BUTTONS do
				local slot = modeData[button]
				if type(slot) == "table" then
					visit(slot, mode, button)
				end
			end
		end
	end
end

function SaveData.PreLoadSaveData(data, onComplete)
	local items, pets = {}, {}
	local getPetInfo = C_PetJournal and C_PetJournal.GetPetInfoByPetID
	local function CheckItem(id)
		if (type(id) == "number" or type(id) == "string") and not C_Item.GetItemInfo(id) then
			items[id] = true
		end
	end

	if type(data.Rat) == "table" then
		for _, specData in pairs(data.Rat) do
			VisitSlots(specData, function(slot)
				if slot.type == "item" then
					CheckItem(slot.detail)
				elseif slot.type == "battlepet" and getPetInfo and type(slot.detail) == "string"
					and not getPetInfo(slot.detail) then
					pets[slot.detail] = true
				end
			end)
		end
	end

	if not next(items) and not next(pets) then
		onComplete()
		return
	end

	-- Poll only while saved actions still need uncached information.
	local attempts = 0
	C_Timer.NewTicker(1, function(ticker)
		attempts = attempts + 1
		for id in pairs(items) do
			if C_Item.GetItemInfo(id) then
				items[id] = nil
			end
		end
		for id in pairs(pets) do
			if getPetInfo(id) then
				pets[id] = nil
			end
		end
		if attempts == 15 or (not next(items) and not next(pets)) then
			ticker:Cancel()
			onComplete()
		end
	end)
end

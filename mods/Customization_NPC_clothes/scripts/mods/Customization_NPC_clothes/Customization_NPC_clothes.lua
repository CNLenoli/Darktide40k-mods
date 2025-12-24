local mod = get_mod("Customization_NPC_clothes")
local MasterItems = require("scripts/backend/master_items")
local ItemPackage = require("scripts/foundation/managers/package/utilities/item_package")

local DEFAULT = "default"

local override_map = {
    slot_gear_upperbody = "override_gear_upperbody",
    slot_body_arms = "override_body_arms",
    slot_gear_lowerbody = "override_gear_lowerbody",
    slot_gear_extra_cosmetic = "override_gear_extra_cosmetic",	
    slot_gear_head = "override_body_face",
	slot_gear_hair = "override_body_hair",
    slot_body_hair_color = "override_body_hair_color",	
}

local override_lookup_map = {
    override_gear_upperbody = "slot_gear_upperbody",
    override_body_arms = "slot_body_arms",
    override_gear_lowerbody = "slot_gear_lowerbody",
    override_gear_extra_cosmetic = "slot_gear_extra_cosmetic",	
    override_body_face = "slot_gear_head",
    override_body_hair = "slot_body_hair",
    override_body_hair_color = "slot_body_hair_color",		
}

local patch_body_map = {
	slot_gear_upperbody = {
		"slot_body_torso",
	},
}

mod.load_item_packages = function(item)
	local dependencies = ItemPackage.compile_item_instance_dependencies(item, MasterItems.get_cached(), nil, nil)
	for package_name, _ in pairs(dependencies) do
		Managers.package:load(package_name, "npc_clothes")
	end
end

local function is_human()
    local player = Managers.player:local_player(1)
    local profile = player:profile()
    if not profile or not profile.archetype then
        return
    end
    local ogryn_or_human = profile.archetype.breed == "ogryn" or profile.archetype.breed == "human"
    return ogryn_or_human
end

local function get_body_item_name(slot)
	local player = Managers.player:local_player(1)
	local profile = player:profile()
	if not profile or not profile.loadout then
		return
	end
	if not profile.loadout[slot] then
		return
	end
	return profile.loadout[slot].name
end

local function get_override_item(item, slot)
	local override_item = nil
	for slot_name, opt in pairs(override_map) do
		if slot == slot_name then
			if mod:get(opt) ~= DEFAULT then
				override_item = MasterItems.get_item(mod:get(opt))
				mod.load_item_packages(override_item)
				if is_human() then
					return override_item and override_item or item
				end
			end
		end
	end
	return item
end

local function patch_slot_body_items(func, self, item, slot_name, ...)
	if not is_human() then
		return
	end
	for orig_slot, patch_slots in pairs(patch_body_map) do
		if slot_name == orig_slot then
			for _, patch_slot in ipairs(patch_slots) do
				local override_key = override_map[patch_slot]
				if override_key == nil or (override_key ~= nil and mod:get(override_key) == DEFAULT) then
					local patch_item_name = get_body_item_name(patch_slot)
					if patch_item_name then
						local patch_item = MasterItems.get_item(patch_item_name)
						mod.load_item_packages(patch_item)
						func(self, patch_item, patch_slot, ...)
					end
				end
			end
		end
	end
end

mod.on_setting_changed = function(setting_id)
	if override_lookup_map[setting_id] then
		if mod:get(setting_id) ~= DEFAULT then
			local override_item = MasterItems.get_item(mod:get(setting_id))
			mod.load_item_packages(override_item)
		end
	end
end

mod:hook(CLASS.PlayerUnitVisualLoadoutExtension, "_equip_item_to_slot", function(func, self, item, slot_name, ...)
	if tonumber(self._player:character_id()) then
		return func(self, item, slot_name, ...)
	end
	patch_slot_body_items(func, self, item, slot_name, ...)
	item = get_override_item(item, slot_name)
	func(self, item, slot_name, ...)
end)

mod:hook(CLASS.UIProfileSpawner, "_change_slot_item", function(func, self, slot_id, item)
	local spawn_data = self._loading_profile_data or self._character_spawn_data
	if not spawn_data or not spawn_data.profile or not Managers.player:local_player(1)._profile then
		return func(self, slot_id, item)
	end
	if spawn_data.profile.character_id ~= Managers.player:local_player(1)._profile.character_id then
		return func(self, slot_id, item)
	end

	item = get_override_item(item, slot_id)
	func(self, slot_id, item)
end)

mod:hook(CLASS.MispredictPackageHandler, "_unload_item_packages", function(func, self, item)
	if not item then
		return
	end

	local mission = self._mission
	local dependencies = ItemPackage.compile_item_instance_dependencies(item, self._item_definitions, nil, mission)

	for package_name, _ in pairs(dependencies) do
		local loaded_packages = self._loaded_packages[package_name]

		if loaded_packages then
			local load_id = table.remove(loaded_packages, #loaded_packages)

			Managers.package:release(load_id)

			if table.is_empty(loaded_packages) then
				self._loaded_packages[package_name] = nil
			end
		end
	end
end)

mod:hook(CLASS.MispredictPackageHandler, "destroy", function(func, self)
	for fixed_frame, items in pairs(self._pending_unloads) do
		for i = 1, #items do
			local item = items[i]

			self:_unload_item_packages(item)
		end
	end

	self._pending_unloads = nil
	self._loaded_packages = nil
end)

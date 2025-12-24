local mod = get_mod("enginseers_workbench")

local damage_profile_utility = mod:io_dofile("enginseers_workbench/scripts/mods/enginseers_workbench/utility/damage_profile_utility")
local damage_profile_clone_set = {}

local function clear_cache()
	damage_profile_clone_set = {}
end

local function apply_stickiness(action_key, target_stickiness_settings, update_stickiness)
		if next(update_stickiness) == nil then
			return nil
		end
		
		if target_stickiness_settings == nil then
			local stickyness_default = mod:io_dofile("enginseers_workbench/scripts/mods/enginseers_workbench/data/hit_stickyness_default")
			target_stickiness_settings = stickyness_default
		end
		
		if update_stickiness.sticks ~= nil then
			target_stickiness_settings.always_sticky = update_stickiness.sticks
		end
		
		if update_stickiness.duration then
			target_stickiness_settings.duration = update_stickiness.duration
		end
		
		if update_stickiness.tick_count ~= nil then
			target_stickiness_settings.damage.instances = update_stickiness.tick_count
		end
		
		if update_stickiness.damage_profile then
			local damage_profile = damage_profile_clone_set[action_key..".damage_profile"]
			if damage_profile == nil then
				damage_profile = clone(target_stickiness_settings.damage.damage_profile)
				damage_profile_clone_set[action_key..".damage_profile"] = damage_profile
			end
			target_stickiness_settings.damage.damage_profile = damage_profile_utility.apply_damage_profile_update(damage_profile, update_stickiness.damage_profile)
		end
		
		if update_stickiness.last_damage_profile then
			local damage_profile = damage_profile_clone_set[action_key..".last_damage_profile"]
			if damage_profile == nil then
				damage_profile = clone(target_stickiness_settings.damage.last_damage_profile)
				damage_profile_clone_set[action_key..".last_damage_profile"] = damage_profile
			end
			target_stickiness_settings.damage.last_damage_profile = damage_profile_utility.apply_damage_profile_update(damage_profile, update_stickiness.last_damage_profile)
		end
		
		if update_stickiness.dodge_damage_profile then
			local damage_profile = damage_profile_clone_set[action_key..".dodge_damage_profile"]
			if damage_profile == nil then
				damage_profile = clone(target_stickiness_settings.damage.dodge_damage_profile)
				damage_profile_clone_set[action_key..".dodge_damage_profile"] = damage_profile
			end
			target_stickiness_settings.damage.dodge_damage_profile = damage_profile_utility.apply_damage_profile_update(damage_profile, update_stickiness.dodge_damage_profile)
		end
		return target_stickiness_settings
	end

return {
	apply_stickiness = apply_stickiness,
	clear_cache = clear_cache,
}
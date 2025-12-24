--[[
Title: Enginseer's Workbench
Author: Agayek
Date: 11/23/2025
Version: 1.0
--]]

local mod = get_mod("enginseers_workbench")

local custom_stats = mod:io_dofile("enginseers_workbench/scripts/mods/enginseers_workbench/custom_stat_block_melee")
local damage_profile_utility = mod:io_dofile("enginseers_workbench/scripts/mods/enginseers_workbench/utility/damage_profile_utility")
local chain_action_utility = mod:io_dofile("enginseers_workbench/scripts/mods/enginseers_workbench/utility/chain_action_utility")
local stickiness_utility = mod:io_dofile("enginseers_workbench/scripts/mods/enginseers_workbench/utility/stickiness_utility")

local template_name = nil

mod.print_template_name = function()
	mod:echo(mod:localize("weapon_name_label")..": "..tostring(template_name))
end

function clone(table_to_copy)
	local copy
	if type(table_to_copy) == "table" then
		copy = {}
		for key, value in next, table_to_copy, nil do
			copy[clone(key)] = clone(value)
		end
		setmetatable(copy, clone(getmetatable(table_to_copy)))
	else
		copy = table_to_copy
	end
	return copy
end

local action_clone_set = {}
local damage_profile_clone_set = {}
local special_damage_profile_clone_set = {}

local function clear_cache()
	action_clone_set = {}
	damage_profile_clone_set = {}
	special_damage_profile_clone_set = {}
end

local function clear_all_caches()
	clear_cache()
	if stickiness_utility then
		stickiness_utility.clear_cache()
	end
end

mod.update_weapon_template = function(self, weapon_template)
	if weapon_template then
		template_name=weapon_template.name
		if weapon_template.name == custom_stats.weapon_name then
			for update_key, update_action in pairs(custom_stats.actions) do
				if update_action.copy_from then
					local new_action = action_clone_set[update_action.copy_from]
					if new_action == nill then
						for weapon_key, weapon_action in pairs(weapon_template.actions) do
							if weapon_key == update_action.copy_from then
								new_action = clone(weapon_action)
								action_clone_set[update_action.copy_from] = new_action
								weapon_template.actions[update_key] = new_action
								break
							end
						end
					else
						if weapon_template.actions[update_key] == nill then
							weapon_template.actions[update_key] = new_action
						end
					end
				end
			end
			
			if custom_stats.special_details and weapon_template.weapon_special_tweak_data then
				if custom_stats.special_details.special_duration > 0 then
					weapon_template.weapon_special_tweak_data.active_duration = custom_stats.special_details.special_duration
				else
					weapon_template.weapon_special_tweak_data.active_duration = nil
				end
				if custom_stats.special_details.num_activations > 0 then
					weapon_template.weapon_special_tweak_data.num_activations = custom_stats.special_details.num_activations
				else
					weapon_template.weapon_special_tweak_data.num_activations = nil
				end
			end
			
			for weapon_key, weapon_action in pairs(weapon_template.actions) do
				for update_key, update_action in pairs(custom_stats.actions) do
					if weapon_key == update_key then
						if update_action.total_time then
							weapon_action.total_time  = 5 --update_action.total_time
						end
						if update_action.total_time_deactivate then
							weapon_action.total_time_deactivate = update_action.total_time_deactivate
						end
					
						if update_action.during_sprint then
							weapon_action.allowed_during_sprint = update_action.during_sprint
						end
						if update_action.range then
							weapon_action.range_mod = update_action.range
						end
						
						if update_action.damage_window_start then
							weapon_action.damage_window_start = update_action.damage_window_start
						end
						if update_action.damage_window_end then
							weapon_action.damage_window_end = update_action.damage_window_end
						end
				
						if weapon_action.allowed_chain_actions and update_action.chain_actions then
							weapon_action.allowed_chain_actions = chain_action_utility.apply_chain_actions(weapon_key, weapon_action.allowed_chain_actions, update_action.chain_actions)
						end
						
						if update_action.stickiness then
							weapon_action.hit_stickyness_settings = stickiness_utility.apply_stickiness(weapon_key, weapon_action.hit_stickyness_settings, update_action.stickiness)
						end
						
						if update_action.special_stickiness then
							weapon_action.hit_stickyness_settings_special_active = stickiness_utility.apply_stickiness(weapon_key, weapon_action.hit_stickyness_settings_special_active, update_action.special_stickiness)
						end
						
						if update_action.damage_profile then
							local damage_profile = damage_profile_clone_set[update_key..".damage_profile"]
							if damage_profile == nil then
								damage_profile = clone(weapon_action.damage_profile)
								damage_profile_clone_set[update_key..".damage_profile"] = damage_profile
							end
							weapon_action.damage_profile = damage_profile_utility.apply_damage_profile_update(damage_profile, update_action.damage_profile)
							weapon_action.damage_profile_on_abort = weapon_action.damage_profile
						end
						
						if update_action.damage_profile_special_active then
							local damage_profile = damage_profile_clone_set[update_key..".damage_profile_special_active"]
							if damage_profile == nil then
								damage_profile = clone(weapon_action.damage_profile_special_active)
								damage_profile_clone_set[update_key..".damage_profile_special_active"] = damage_profile
							end
							weapon_action.damage_profile_special_active = damage_profile_utility.apply_damage_profile_update(damage_profile, update_action.damage_profile_special_active)
						end
						
						if update_action.action_condition_func then
							weapon_action.action_condition_func = update_action.action_condition_func
						end
						
						break
					end
				end
			end
		end
	end
end

local init = true

local WeaponTemplate = require("scripts/utilities/weapon/weapon_template")

mod:hook(WeaponTemplate, "current_weapon_template", function(func, weapon_action_component)
	local template = func(weapon_action_component)
	mod:update_weapon_template(template)
	return template
end)

mod.on_all_mods_loaded = function()
	clear_all_caches()
end

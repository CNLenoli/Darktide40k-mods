local mod = get_mod("enginseers_workbench")

local function apply_damage_profile_update(target_profile, update_profile)
		if target_profile.overrides ~= nil then
			target_profile.overrides = nil
			target_profile.parent_template_name = nil
		end
		
		if update_profile.attack_strength then
			target_profile.melee_attack_strength = update_profile.attack_strength
		end
		
		if update_profile.default_adm then
			target_profile.armor_damage_modifier = update_profile.default_adm
		end
		
		if update_profile.finesse_multiplier then
			target_profile.finesse_ability_damage_multiplier = update_profile.finesse_multiplier
		end
		
		if update_profile.cleave then
			target_profile.cleave_distribution = update_profile.cleave
		end
		
		if update_profile.weapon_special ~= nil then
			target_profile.weapon_special = update_profile.weapon_special
		end
		
		if update_profile.ignore_stagger_reduction ~= nil then
			target_profile.ignore_stagger_reduction = update_profile.ignore_stagger_reduction
		end
		
		if update_profile.damage.targets then
			target_profile.targets = {}
			for key, damage_entry in pairs(update_profile.damage.targets) do
				if key == "default" then
					break
				end
				
				local target = {}
				if damage_entry.custom_adm then
					target.armor_damage_modifier = damage_entry.custom_adm
				end
				
				if damage_entry.finesse_multiplier then
					target.boost_curve_multiplier_finesse = damage_entry.finesse_multiplier
				end
				
				if damage_entry.power_multiplier then
					target.power_level_multiplier = damage_entry.power_multiplier
				end
				
				target.power_distribution = {attack={}, impact={}}
				target.power_distribution.attack = damage_entry.damage
				target.power_distribution.impact = damage_entry.impact
				table.insert(target_profile.targets, target)
			end
			
			if update_profile.damage.default then
				target_profile.targets.default_target = {}
				
				if update_profile.damage.default.custom_adm then
					target_profile.targets.default_target.armor_damage_modifier = update_profile.damage.default.custom_adm
				end
				
				if update_profile.damage.default.finesse_multiplier then
					target_profile.targets.default_target.boost_curve_multiplier_finesse = update_profile.damage.default.finesse_multiplier
				end
				
				if update_profile.damage.default.power_multiplier then
					target_profile.targets.default_target.power_level_multiplier = update_profile.damage.default.power_multiplier
				end
				
				target_profile.targets.default_target.power_distribution = {attack={}, impact={}}
				target_profile.targets.default_target.power_distribution.attack = update_profile.damage.default.damage
				target_profile.targets.default_target.power_distribution.impact = update_profile.damage.default.impact
			end
		end
		return target_profile
	end

return {
	apply_damage_profile_update = apply_damage_profile_update
}
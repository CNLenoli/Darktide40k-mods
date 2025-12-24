local DamageProfileTemplates = require("scripts/settings/damage/damage_profile_templates")
local DamageSettings = require("scripts/settings/damage/damage_settings")
local melee_sticky_disallowed_hit_zones = {}

return {
	always_sticky = true,
	disable_vertical_force_view = true,
	disallow_chain_actions = true,
	duration = 0.3,
	sensitivity_modifier = 0.9,
	start_anim_event = "attack_hit_stick",
	stop_anim_event = "yank_out",
	damage = {
		instances = 1,
		damage_profile = DamageProfileTemplates.light_chainaxe_sticky,
		damage_type = DamageSettings.damage_types.sawing_stuck,
		last_damage_profile = DamageProfileTemplates.light_chainaxe_sticky_last_quick,
	},
	disallowed_hit_zones = melee_sticky_disallowed_hit_zones,
	movement_curve = {
		{
			modifier = 0.75,
			t = 0.5,
		},
		{
			modifier = 0.85,
			t = 0.55,
		},
		{
			modifier = 0.9,
			t = 0.6,
		},
		{
			modifier = 0.95,
			t = 1,
		},
		{
			modifier = 1,
			t = 1.3,
		},
		start_modifier = 0.6,
	},
}
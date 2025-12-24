local mod = get_mod("audible_ability_recharge")

return {
	name = mod:localize("mod_name"),
	description = mod:localize("mod_description"),
	is_togglable = true,
	options = {
		widgets = {
			{
				setting_id = "ability_charge_1_sound",type = "dropdown", default_value =  "wwise/events/minions/play_chaos_spawn_ground_impact_large_default", options = {
					{text = "chaos_spawn_ground_impact_large_default", value = "wwise/events/minions/play_chaos_spawn_ground_impact_large_default"},
					{text = "auspex_bio_minigame_selection_right", value = "wwise/events/player/play_device_auspex_bio_minigame_selection_right"},
					{text = "auspex_bio_minigame_selection_wrong", value = "wwise/events/player/play_device_auspex_bio_minigame_selection_wrong"},
					{text = "psyker_lightning_bolt_impact_death", value = "wwise/events/weapon/play_psyker_lightning_bolt_impact_death"},
					{text = "bullet_hits_explosive_gen", value = "wwise/events/weapon/play_bullet_hits_explosive_gen"}, 
					{text = "plague_ogryn_stomp_metal", value = "wwise/events/minions/play_enemy_character_foley_plague_ogryn_stomp_metal"},
					{text = "plasma_gun_overheat_intensity", value = "wwise/events/weapon/play_plasmagun_overheat_intensity_01"},
					{text = "psyker_lightning_bolt", value = "wwise/events/weapon/play_psyker_lightning_bolt"},
					{text = "hits_blunt_shield", value = "wwise/events/weapon/melee_hits_blunt_shield"},
					{text = "zealot_bolstering_prayer", value = "wwise/events/player/play_ability_zealot_bolstering_prayer"},
					{text = "netgun_shot", value = "wwise/events/minions/play_weapon_netgunner"},
					{text = "ogryn_taunt_shout", value = "wwise/events/player/play_ogryn_ability_taunt"},
					{text = "psyker_shout", value = "wwise/events/player/play_psyker_ability_shout"},
					{text = "veteran_shout", value = "wwise/events/player/play_veteran_ability_shout"},
				},


			},{
				setting_id = "ability_charge_2_sound",type = "dropdown", default_value =  "wwise/events/minions/play_chaos_spawn_ground_impact_large_default", options = {
					{text = "chaos_spawn_ground_impact_large_default", value = "wwise/events/minions/play_chaos_spawn_ground_impact_large_default"},
					{text = "auspex_bio_minigame_selection_right", value = "wwise/events/player/play_device_auspex_bio_minigame_selection_right"},
					{text = "auspex_bio_minigame_selection_wrong", value = "wwise/events/player/play_device_auspex_bio_minigame_selection_wrong"},
					{text = "psyker_lightning_bolt_impact_death", value = "wwise/events/weapon/play_psyker_lightning_bolt_impact_death"},
					{text = "bullet_hits_explosive_gen", value = "wwise/events/weapon/play_bullet_hits_explosive_gen"}, 
					{text = "plague_ogryn_stomp_metal", value = "wwise/events/minions/play_enemy_character_foley_plague_ogryn_stomp_metal"},
					{text = "plasma_gun_overheat_intensity", value = "wwise/events/weapon/play_plasmagun_overheat_intensity_01"},
					{text = "psyker_lightning_bolt", value = "wwise/events/weapon/play_psyker_lightning_bolt"},
					{text = "hits_blunt_shield", value = "wwise/events/weapon/melee_hits_blunt_shield"},
					{text = "zealot_bolstering_prayer", value = "wwise/events/player/play_ability_zealot_bolstering_prayer"},
					{text = "netgun_shot", value = "wwise/events/minions/play_weapon_netgunner"},
					{text = "ogryn_taunt_shout", value = "wwise/events/player/play_ogryn_ability_taunt"},
					{text = "psyker_shout", value = "wwise/events/player/play_psyker_ability_shout"},
					{text = "veteran_shout", value = "wwise/events/player/play_veteran_ability_shout"},
				},
			},

		}
	}
}
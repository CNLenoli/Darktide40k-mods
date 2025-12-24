local mod = get_mod("Customization_NPC_clothes")


return {
	name = mod:localize("mod_name"),
	description = mod:localize("mod_description"),
	is_togglable = true,
	options = {
		widgets = {
			{
				setting_id = "slot_overrides",
				type = "group",
				sub_widgets = {
					{
					 	setting_id = "override_body_face",
					 	type = "dropdown",
					 	default_value = "default",
					 	options = {
					 		{
					 			text = "默认",
					 			value = "default"
					 		},
					 		{
					 			text = "item_head_servitor_1",
					 			value = "content/items/characters/player/human/gear_head/servitor_head_01",
					 		},
					 		{
					 			text = "item_head_servitor_2",
					 			value = "content/items/characters/player/human/gear_head/servitor_head_02",
					 		},
					 		{
					 			text = "item_head_servitor_3",
					 			value = "content/items/characters/player/human/gear_head/servitor_head_03",
					 		},
					 		{
					 			text = "item_head_hadron",
					 			value = "content/items/characters/player/human/faces/npc_hadron_seven_three_face",
					 		},
					 		{
					 			text = "item_head_helmet",
					 			value = "content/items/characters/player/human/gear_head/d7_veteran_m_headgear",
					 		},
					 		{
					 			text = "chaos_berserker",
					 			value = "content/items/characters/minions/chaos_traitor_guard/attachments_gear/traitor_guard_captain_helmet_02",
					 		},
					 		{
					 			text = "chaos_berserker_2",
					 			value = "content/items/characters/minions/chaos_cultist_melee_elite/attachments_base/face_01_tattoo_02",
					 		},
					 		{
					 			text = "chaos_captain",
					 			value = "content/items/characters/minions/chaos_traitor_guard/attachments_gear/traitor_guard_captain_helmet_03",
					 		},
					 		{
					 			text = "chaos_captain_twin_1",
					 			value = "content/items/characters/minions/chaos_traitor_guard/attachments_gear/chaos_traitor_guard_traitor_guard_lieutanant_helmet_01",
					 		},
					 		{
					 			text = "chaos_captain_twin_2",
					 			value = "content/items/characters/minions/chaos_traitor_guard/attachments_gear/chaos_traitor_guard_traitor_guard_lieutanant_helmet_01_a",
					 		},
					 		{
					 			text = "chaos_sniper",
					 			value = "content/items/characters/minions/chaos_traitor_guard/attachments_gear/hood_and_goggles_a",
					 		},
							{
								text = "chaos_daemonhost_set",
								value = "content/items/characters/minions/chaos_daemonhost_witch/attachments_base/body",
							},
							{
								text = "chaos_poxwalker",
								value = "content/items/characters/minions/chaos_poxwalker/attachments_gear/horn_head_04",
							},
					 	},
					},
					{
						setting_id = "override_gear_upperbody",
						type = "dropdown",
						default_value = "default",
						options = {
							{
								text = "默认",
								value = "default",
							},
							{
								text = "item_upperbody_servitor_1",
								value = "content/items/characters/player/human/gear_torso/servitor_torso_01",
							},
							{
								text = "item_upperbody_servitor_2",
								value = "content/items/characters/player/human/gear_torso/servitor_torso_02",
							},
							{
								text = "item_upperbody_servitor_3",
								value = "content/items/characters/player/human/gear_torso/servitor_torso_03",
							},
							{
								text = "item_upperbody_hadron",
								value = "content/items/characters/player/human/gear_torso/npc_hadron_seven_three_upperbody",
							},
							{
								text = "item_upperbody_npc_contracts",
								value = "content/items/characters/player/human/gear_torso/npc_upperbody_m",
							},
							{ 
								text = "training_grounds_psyker_female_torso",
								value = "content/items/characters/player/human/attachment_base/training_grounds_psyker_female_torso" 
							},
							{ 
								text = "rannick_upperbody",
								value = "content/items/characters/player/human/gear_torso/npc_iven_rannick_upperbody" 
							},
							{ 
								text = "morrow_upperbody",
								value = "content/items/characters/player/human/gear_torso/npc_vin_morrow_upperbody" 
							},
							{ 
								text = "masozi_upperbody",
								value = "content/items/characters/player/human/gear_torso/npc_gillia_masozi_upperbody" 
							},
							{
								text = "mod_upperbody_empty",
								value = "content/items/characters/player/human/gear_upperbody/empty_upperbody"
							},
							{
								text = "chaos_berserker",
								value = "content/items/characters/minions/chaos_traitor_guard/attachments_base/upperbody_a_berserker",
							},
					 		{
					 			text = "chaos_berserker_2",
					 			value = "content/items/characters/minions/chaos_cultist_melee_elite/attachments_base/upperbody_a_tattoo_02",
					 		},
					 		{
					 			text = "chaos_captain",
					 			value = "content/items/characters/minions/chaos_traitor_guard/attachments_base/upperbody_b_captain",
					 		},
					 		{
					 			text = "chaos_sniper",
					 			value = "content/items/characters/minions/chaos_traitor_guard/attachments_base/upperbody_a_sniper",
					 		},
							{
								text = "chaos_daemonhost_set",
								value = "content/items/characters/minions/chaos_daemonhost_witch/attachments_base/body",
							},
							{
								text = "chaos_poxwalker_set",
								value = "content/items/characters/minions/chaos_poxwalker_bomber/attachments_base/body",
							},
						},
					},
					{
						setting_id = "override_body_arms",
						type = "dropdown",
						default_value = "default",
						options = {
							{
								text = "默认",
								value = "default",
							},
							{
								text = "item_arms_servitor",
								value = "content/items/characters/player/human/gear_arms/servitor_arms_01",
							},
							{
								text = "item_arms_servitor2",
								value = "content/items/characters/player/human/gear_arms/servitor_arms_02",
							},
							{
								text = "item_arms_servitor3",
								value = "content/items/characters/player/human/gear_arms/welder_servitor_arms_01",
							},
							{
								text = "item_arms_hadron",
								value = "content/items/characters/player/human/gear_arms/npc_hadron_seven_three_arms",
							},
							{
								text = "item_arms_npc_contracts_gloves",
								value = "content/items/characters/player/human/gear_hands/npc_upperbody_m_gloves",
							},
							{
								text = "training_grounds_psyker_female_arms",
								value = "content/items/characters/player/human/attachment_base/training_grounds_psyker_female_arms",
							},
							--{ 
								--text = "rannick_gloves",
								--value = "content/items/characters/player/human/gear_hands/npc_iven_rannick_gloves" 
							--},
							{ 
								text = "morrow_gloves",
								value = "content/items/characters/player/human/gear_hands/npc_vin_morrow_gloves" 
							},
						},
					},
					{
						setting_id = "override_gear_lowerbody",
						type = "dropdown",
						default_value = "default",
						options = {
							{
								text = "默认",
								value = "default",
							},
							{
								text = "item_lowerbody_servitor",
								value = "content/items/characters/player/human/gear_legs/servitor_lowerbody_01",
							},
							{
								text = "item_lowerbody_hadron",
								value = "content/items/characters/player/human/gear_legs/npc_hadron_seven_three_lowerbody",
							},
							--{
								--text = "item_lowerbody_npc_contracts",
								--value = "content/items/characters/player/human/gear_legs/imperial_guard_lowerbody_01",
							--},
							{
								text = "training_grounds_psyker_female_legs",
								value = "content/items/characters/player/human/attachment_base/training_grounds_psyker_female_legs"
							},
							--{
								--text = "rannick_pants",
								--value = "content/items/characters/player/human/gear_legs/npc_iven_rannick_pants"
							--},
							{
								text = "morrow+rannick+masozi_lowerbody",
								value = "content/items/characters/player/human/gear_legs/npc_vin_morrow_lowerbody"
							},
							{
								text = "mod_lowerbody_empty",
								value = "content/items/characters/player/human/gear_lowerbody/empty_lowerbody"
							},
							{
								text = "chaos_berserker",
								value = "content/items/characters/minions/chaos_traitor_guard/attachments_base/lowerbody_b_berserker",
							},
							{
								text = "chaos_berserker_2",
								value = "content/items/characters/minions/chaos_cultist_melee_elite/attachments_base/lowerbody_a",
							},
					 		{
					 			text = "chaos_captain",
					 			value = "content/items/characters/minions/chaos_traitor_guard/attachments_base/lowerbody_b_captain",
					 		},
					 		{
					 			text = "chaos_sniper",
					 			value = "content/items/characters/minions/chaos_traitor_guard/attachments_base/lowerbody_a_sniper",
					 		},
							{
								text = "chaos_daemonhost_set",
								value = "content/items/characters/minions/chaos_daemonhost_witch/attachments_base/body",
							},
							{
								text = "chaos_poxwalker_set",
								value = "content/items/characters/minions/chaos_poxwalker_bomber/attachments_base/body",
							},
						},
					},
					{
						setting_id = "override_gear_extra_cosmetic",
						type = "dropdown",
						default_value = "default",
						options = {
							{
								text = "默认",
								value = "default",
							},
							{
								text = "item_extra_cosmetic_book",
								value = "content/items/characters/player/human/backpacks/backpack_book_a",
							},
							{
								text = "item_arms_servitor_right",
								value = "content/items/characters/player/human/gear_arms/servitor_arms_02_hand_01",
							},
							{
								text = "item_servitor_chestplate",
								value = "content/items/characters/player/human/gear_attachments/servitor_chestplate_01",
							},
							{ 
								text = "mod_arms_hadron_left",
								value = "content/items/characters/player/human/gear_arms/npc_hadron_seven_three_hand_left" 
							},
							{
					 			text = "item_legs_hadron",
					 			value = "content/items/characters/player/human/gear_feet/astra_shoes_f",
					 		},
							{
								text = "item_arms_npc_contracts_sleeves",
								value = "content/items/characters/player/human/gear_arms/npc_upperbody_m_arms",
							},
							{
								text = "rannick_accessories",
								value = "content/items/characters/player/human/gear_attachments/npc_iven_rannick_accessories",
							},
							{
								text = "rannick_sleeves",
								value = "content/items/characters/player/human/gear_arms/npc_iven_rannick_arms",
							},
							{
								text = "morrow_sleeves",
								value = "content/items/characters/player/human/gear_arms/npc_vin_morrow_arms",
							},
							{ 
								text = "masozi_sleeves",
								value = "content/items/characters/player/human/gear_arms/npc_gillia_masozi_arms" 
							},
							{
								text = "training_ground_psyker_attachment",
								value = "content/items/characters/player/human/gear_attachments/training_ground_psyker_attachment",
							},
							{
								text = "chaos_berserker",
								value = "content/items/characters/minions/chaos_traitor_guard/attachments_gear/melee_elite_a_berserker",
							},
							{
								text = "chaos_berserker_2",
								value = "content/items/characters/minions/chaos_cultist_melee_elite/attachments_gear/attachment_01",
							},
							{
								text = "chaos_sniper_cloak",
								value = "content/items/characters/minions/chaos_traitor_guard/attachments_gear/special_sniper",
							},
							{
								text = "chaos_captain_cloak",
								value = "content/items/characters/minions/chaos_traitor_guard/attachments_gear/captain_01_var_04",
							},
							{
								text = "twin_captain_shoulderpad_1",
								value = "content/items/characters/minions/chaos_traitor_guard/attachments_gear/chaos_traitor_guard_lieutenant_a",
							},
							{
								text = "twin_captain_shoulderpad_2",
								value = "content/items/characters/minions/chaos_traitor_guard/attachments_gear/chaos_traitor_guard_lieutenant_d",
							},
							{
								text = "chaos",
								value = "content/items/characters/minions/chaos_traitor_guard/attachments_gear/midrange_elite_a",
							},
							{
								text = "chaos2",
								value = "content/items/characters/minions/chaos_traitor_guard/attachments_gear/longrange_a",
							},
							{
								text = "special_grenadier",
								value = "content/items/characters/minions/chaos_cultists/attachments_gear/special_grenadier",
							},
							{
								text = "special_grenadier_grenade",
								value = "content/items/characters/minions/chaos_traitor_guard/attachments_gear/special_grenadier",
							},
							{
								text = "special_netgunner",
								value = "content/items/characters/minions/chaos_traitor_guard/attachments_gear/special_netgunner",
							},
							{
								text = "special_flamethrower",
								value = "content/items/characters/minions/chaos_traitor_guard/attachments_gear/special_flamethrower",
							},
							{
								text = "special_flamethrower_2",
								value = "content/items/characters/minions/chaos_cultists/attachments_gear/special_flamethrower",
							},
						},
					},
				},
			},
		}
	}
}

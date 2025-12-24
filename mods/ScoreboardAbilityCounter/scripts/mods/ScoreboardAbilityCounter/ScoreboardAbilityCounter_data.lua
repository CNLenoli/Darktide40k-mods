local mod = get_mod("ScoreboardAbilityCounter")

return {
	name = mod:localize("mod_name"),
	description = mod:localize("mod_description"),
	is_togglable = true,
	options = {
		widgets = {
			{
				setting_id = "option_ability_used",
				type = "checkbox",
				default_value = true,
			},
		},
	},
}


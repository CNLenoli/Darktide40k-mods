local mod = get_mod("CThruShields")

return {
	name = mod:localize("mod_name"),
	description = mod:localize("mod_description"),
	is_togglable = false,
	options = {
		widgets = {
			{
				setting_id  = "shield_transparent_group",
				type        = "group",
				sub_widgets = {
					{
						setting_id    = "shield_transparent",
						type          = "numeric",
						default_value = 2,
						range         = { 0, 5 },
						step_size_value = 1,
						change = function(new_value)
							mod:set(shield_transparent)
						end,
						get = function()
							return mod:get(shield_transparent) or 2
						end
					},
				}
			},
		}
	}
}

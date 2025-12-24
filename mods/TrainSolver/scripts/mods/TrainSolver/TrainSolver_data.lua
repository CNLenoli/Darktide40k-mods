local mod = get_mod("TrainSolver")

return {
	name = mod:localize("mod_name"),
	description = mod:localize("mod_description"),
	is_togglable = true,
	options = {
		widgets = {
		{
			setting_id = "strength",
			type = "numeric",
			default_value = 1,
			range = {0.3, 3},
			decimals_number = 1,  
		}
	}
}
}

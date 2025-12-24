local mod = get_mod("enginseers_workbench")

return {
	name = mod:localize("mod_name"),
	description = mod:localize("mod_description"),
	is_togglable = true,
	options = {
		widgets = {
			{	
				["setting_id"] = "show_weapon_name",
				["type"] = "keybind",
				["keybind_trigger"] = "pressed",
				["default_value"] = {},
				["keybind_type"] = "function_call",
				["function_name"] = "print_template_name"
			},
		},
	},
}
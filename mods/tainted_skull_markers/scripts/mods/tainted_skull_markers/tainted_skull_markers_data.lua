local mod = get_mod("tainted_skull_markers")

return {
    name = mod:localize("mod_name"), description = mod:localize("mod_description"), is_togglable = false, options = {
        widgets = {
            {
                setting_id = "tainted_skull_general_settings", type = "group", sub_widgets = {
                    {setting_id = "tainted_skull_keep_on_screen", type = "checkbox", default_value = false},
                    {setting_id = "tainted_skull_require_line_of_sight", type = "checkbox", default_value = false},
                    {setting_id = "tainted_skull_max_distance", type = "numeric", default_value = 100, range = {20, 100}},
                    {setting_id = "tainted_skull_min_size", type = "numeric", default_value = 0.4, range = {0.2, 1}, decimals_number = 2},
                    {setting_id = "tainted_skull_max_size", type = "numeric", default_value = 1, range = {1, 2}, decimals_number = 2},
                    {setting_id = "tainted_skull_alpha", type = "numeric", default_value = 1, range = {0.1, 1}, decimals_number = 2}
                }
            }, {
                setting_id = "tainted_skull_colour", type = "group", sub_widgets = {
                    {setting_id = "tainted_skull_colour_R", type = "numeric", default_value = 205, range = {0, 255}},
                    {setting_id = "tainted_skull_colour_G", type = "numeric", default_value = 255, range = {0, 255}},
                    {setting_id = "tainted_skull_colour_B", type = "numeric", default_value = 0, range = {0, 255}}
                }
            }
        }

    }
}

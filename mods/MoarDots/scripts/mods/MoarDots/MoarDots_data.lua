-- File: scripts/mods/MoarDots/MoarDots_data.lua
local mod = get_mod("MoarDots")

return {
	name = mod:localize("mod_name"),
    description = mod:localize("mod_description"),
    is_togglable = true,

    options = {
        widgets = {
            {
                setting_id    = "max_distance",
                type          = "numeric",
                default_value = 100,
                range         = { 10, 100 },
                tooltip       = "max_distance_tooltip",
            },
            {
                setting_id      = "offset_z",
                type            = "numeric",
                default_value   = 1.0, -- metres above the unit's node
                range           = { -1.0, 3.0 },
                decimals_number = 1,
                tooltip         = "offset_z_tooltip",
            },
            {
                setting_id      = "world_marker_scale",
                type            = "numeric",
                default_value   = 1.0,
                range           = { 0.5, 3.0 },
                decimals_number = 1,
                tooltip         = "world_marker_scale_tooltip",
            },
            -- {
            --     setting_id    = "screen_clamp",
            --     type          = "checkbox",
            --     default_value = true,
            --     tooltip       = "screen_clamp_tooltip",
            -- },
            -- {
            --     setting_id    = "check_los",
            --     type          = "checkbox",
            --     default_value = true,
            --     tooltip       = "check_los_tooltip",
            -- },
            {
                setting_id    = "disable_vanilla_boss_bars",
                type          = "checkbox",
                default_value = false, -- keep vanilla on by default; player can turn it off
                tooltip       = "disable_vanilla_boss_bars_tooltip",
            },
        }
    }
}

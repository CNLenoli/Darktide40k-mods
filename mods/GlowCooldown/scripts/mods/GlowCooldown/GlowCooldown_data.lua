local mod = get_mod("GlowCooldown")

return {
    name = mod:localize("mod_name"),
    description = mod:localize("mod_description"),
    is_togglable = true,
    options = {
        widgets = {
            {
                setting_id = "show_ability_icon",
                type = "checkbox",
                default_value = true,
                title = "show_icon",
                tooltip = "show_icon_tooltip"
            },
            {
                setting_id = "input_text_vis",
                type = "checkbox",
                default_value = true,
                title = "input_title"
            },
            {
                setting_id = "has_text_vis",
                type = "checkbox",
                default_value = true, 
                title = "text_title"
            },
            {
                setting_id = "cooldown",
                name = "test",
                type = "group",
                title = "cooldown_header",
                sub_widgets = {
                    {
                        setting_id = "cooldown_a",
                        type = "numeric",
                        title = "label_alpha_glow",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1,
                        tooltip = "alpha_tooltip"
                    },
                    {
                        setting_id = "cooldown_r",
                        type = "numeric",
                        title = "label_red_glow",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "cooldown_g",
                        type = "numeric",
                        title = "label_green_glow",
                        default_value = 0,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "cooldown_b",
                        type = "numeric",
                        title = "label_blue_glow",
                        default_value = 0,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "cooldown_frame_a",
                        type = "checkbox",
                        title = "label_frame",
                        default_value = true,
                        tooltip = "frame_tooltip"
                    },
                    {
                        setting_id = "cooldown_frame_r",
                        type = "numeric",
                        title = "label_red_frame",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "cooldown_frame_g",
                        type = "numeric",
                        title = "label_green_frame",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "cooldown_frame_b",
                        type = "numeric",
                        title = "label_blue_frame",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1
                    }
                }
            },
            {
                setting_id = "active_header",
                type = "group",
                title = "active_header",
                description = "Applies to all ablities - those with multiple charges and those with a single charge.",
                sub_widgets = {
                    {
                        setting_id = "active_a",
                        type = "numeric",
                        title = "label_alpha_glow",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1,
                        tooltip = "alpha_tooltip"
                    },
                    {
                        setting_id = "active_r",
                        type = "numeric",
                        title = "label_red_glow",
                        default_value = 0,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "active_g",
                        type = "numeric",
                        title = "label_green_glow",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "active_b",
                        type = "numeric",
                        title = "label_blue_glow",
                        default_value = 0,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "active_frame_a",
                        type = "checkbox",
                        title = "label_frame",
                        default_value = true,
                        tooltip = "frame_tooltip"
                    },
                    {
                        setting_id = "active_frame_r",
                        type = "numeric",
                        title = "label_red_frame",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "active_frame_g",
                        type = "numeric",
                        title = "label_green_frame",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "active_frame_b",
                        type = "numeric",
                        title = "label_blue_frame",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1
                    }
                }
            },
            {
                setting_id = "has_charges",
                type = "group",
                title = "charges_header",
                description = "Multiple charge abilities - at least one charge has been used.",
                sub_widgets = {
                    {
                        setting_id = "has_charges_a",
                        type = "numeric",
                        title = "label_alpha_glow",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1,
                        tooltip = "alpha_tooltip"
                    },
                    {
                        setting_id = "has_charges_r",
                        type = "numeric",
                        title = "label_red_glow",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "has_charges_g",
                        type = "numeric",
                        title = "label_green_glow",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "has_charges_b",
                        type = "numeric",
                        title = "label_blue_glow",
                        default_value = 0,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "has_charges_frame_a",
                        type = "checkbox",
                        title = "label_frame",
                        default_value = true,
                        tooltip = "frame_tooltip"
                    },
                    {
                    setting_id = "has_charges_frame_r",
                        type = "numeric",
                        title = "label_red_frame",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "has_charges_frame_g",
                        type = "numeric",
                        title = "label_green_frame",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "has_charges_frame_b",
                        type = "numeric",
                        title = "label_blue_frame",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1
                    }
                }
            },
            {
                setting_id = "out_of_charges",
                type = "group",
                title = "no_charges_header",
                description = "For multiple charge abilities - No charges remaining.",
                sub_widgets = {
                    {
                        setting_id = "out_of_charges_a",
                        type = "numeric",
                        title = "label_alpha_glow",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1,
                        tooltip = "alpha_tooltip"
                    },
                    {
                        setting_id = "out_of_charges_r",
                        type = "numeric",
                        title = "label_red_glow",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "out_of_charges_g",
                        type = "numeric",
                        title = "label_green_glow",
                        default_value = 0,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "out_of_charges_b",
                        type = "numeric",
                        title = "label_blue_glow",
                        default_value = 0,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "out_of_frame_a",
                        type = "checkbox",
                        title = "label_frame",
                        default_value = true,
                        tooltip = "frame_tooltip"
                    },
                    {
                        setting_id = "out_of_frame_r",
                        type = "numeric",
                        title = "label_red_frame",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "out_of_frame_g",
                        type = "numeric",
                        title = "label_green_frame",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "out_of_frame_b",
                        type = "numeric",
                        title = "label_blue_frame",
                        default_value = 255,
                        range = {0, 255},
                        step_size_value = 1
                    }
                }
            },
            {
                setting_id = "cooldown_paused",
                type = "group",
                title = "cooldown_paused_header",
                description = "For multiple charge abilities - No charges remaining.",
                sub_widgets = {
                    {
                        setting_id = "cooldown_paused_a",
                        type = "numeric",
                        title = "label_alpha_glow",
                        default_value = 200,
                        range = {0, 255},
                        step_size_value = 1,
                        tooltip = "alpha_tooltip"
                    },
                    {
                        setting_id = "cooldown_paused_r",
                        type = "numeric",
                        title = "label_red_glow",
                        default_value = 128,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "cooldown_paused_g",
                        type = "numeric",
                        title = "label_green_glow",
                        default_value = 128,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "cooldown_paused_b",
                        type = "numeric",
                        title = "label_blue_glow",
                        default_value = 0,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {   setting_id = "cooldown_paused_frame_a",
                        type = "checkbox",
                        title = "label_frame",
                        default_value = true,
                        tooltip = "frame_tooltip"
                    },
                    {
                        setting_id = "cooldown_paused_frame_r",
                        type = "numeric",
                        title = "label_red_frame",
                        default_value = 200,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "cooldown_paused_frame_g",
                        type = "numeric",
                        title = "label_green_frame",
                        default_value = 0,
                        range = {0, 255},
                        step_size_value = 1
                    },
                    {
                        setting_id = "cooldown_paused_frame_b",
                        type = "numeric",
                        title = "label_blue_frame",
                        default_value = 200,
                        range = {0, 255},
                        step_size_value = 1
                    }
                }
            }    
        }
    }
}
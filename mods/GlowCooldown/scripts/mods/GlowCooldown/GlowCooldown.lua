local mod = get_mod("GlowCooldown")
local UIHudSettings = require("scripts/settings/ui/ui_hud_settings")
local get_hud_color = UIHudSettings.get_hud_color
local ColorUtilities = require("scripts/utilities/ui/colors")
AbilitySettings = require("scripts/ui/hud/elements/player_ability/hud_element_player_ability_settings")

-- Register custom colors to AbilitySettings with new cooldown state
mod.register_colors = function(self)
    AbilitySettings.cooldown_paused_colors = {
		icon = mod:get("show_ability_icon") and get_hud_color("color_tint_main_3", 200) or {0, 0, 0, 0},
		frame = {
            mod:get("cooldown_paused_frame_a") and 255 or 0,
            mod:get("cooldown_paused_frame_r"),
            mod:get("cooldown_paused_frame_g"),
            mod:get("cooldown_paused_frame_b")
        },
		right_edge = get_hud_color("color_tint_11", 200),
		left_edge = get_hud_color("color_tint_11", 200),
		frame_glow = {
            mod:get("cooldown_paused_a"),
            mod:get("cooldown_paused_r"),
            mod:get("cooldown_paused_g"),
            mod:get("cooldown_paused_b")
        },
		text = mod:get("has_text_vis") and get_hud_color("color_tint_11", 200) or {0, 0, 0, 0},
		input_text = mod:get("input_text_vis") and get_hud_color("color_tint_11", 200) or {0, 0, 0, 0}
	}
    AbilitySettings.active_colors = {
        icon = mod:get("show_ability_icon") and get_hud_color("color_tint_main_2", 200) or {0, 0, 0, 0},
        frame = {
            mod:get("active_frame_a") and 255 or 0,
            mod:get("active_frame_r"),
            mod:get("active_frame_g"),
            mod:get("active_frame_b")
        },
        frame_glow = {
            mod:get("active_a"),
            mod:get("active_r"),
            mod:get("active_g"),
            mod:get("active_b")
        },
        text = mod:get("has_text_vis") and get_hud_color("color_tint_main_1", 255) or {0, 0, 0, 0},
        input_text = mod:get("input_text_vis") and get_hud_color("color_tint_main_1", 255) or {0, 0, 0, 0}
    }
    AbilitySettings.cooldown_colors = {
        icon = mod:get("show_ability_icon") and get_hud_color("color_tint_main_3", 200) or {0, 0, 0, 0},
        frame = {
            mod:get("cooldown_frame_a") and 255 or 0,
            mod:get("cooldown_frame_r"),
            mod:get("cooldown_frame_g"),
            mod:get("cooldown_frame_b")
        },
        frame_glow = {
            mod:get("cooldown_a"),
            mod:get("cooldown_r"),
            mod:get("cooldown_g"),
            mod:get("cooldown_b")
        },
        text = mod:get("has_text_vis") and get_hud_color("color_tint_main_3", 255) or {0, 0, 0, 0},
        input_text = mod:get("input_text_vis") and get_hud_color("color_tint_main_3", 255) or {0, 0, 0, 0}
    }
    AbilitySettings.out_of_charges_cooldown_colors = {
        icon = mod:get("show_ability_icon") and get_hud_color("color_tint_main_3", 200) or {0, 0, 0, 0},
        frame = {
            mod:get("out_of_frame_a") and 255 or 0,
            mod:get("out_of_frame_r"),
            mod:get("out_of_frame_g"),
            mod:get("out_of_frame_b")
        },
        frame_glow = {
            mod:get("out_of_charges_a"),
            mod:get("out_of_charges_r"),
            mod:get("out_of_charges_g"),
            mod:get("out_of_charges_b")
        },
        text = mod:get("has_text_vis") and Color.red(255, true) or {0, 0, 0, 0},
        input_text = mod:get("input_text_vis") and get_hud_color("color_tint_main_3", 255) or {0, 0, 0, 0}
    }
    AbilitySettings.has_charges_cooldown_colors = {
        icon = mod:get("show_ability_icon") and get_hud_color("color_tint_main_3", 200) or {0, 0, 0, 0},
        frame = {
            mod:get("has_charges_frame_a") and 255 or 0,
            mod:get("has_charges_frame_r"),
            mod:get("has_charges_frame_g"),
            mod:get("has_charges_frame_b")
        },
        frame_glow = {
            mod:get("has_charges_a"),
            mod:get("has_charges_r"),
            mod:get("has_charges_g"),
            mod:get("has_charges_b")
        },
        text = mod:get("has_text_vis") and get_hud_color("color_tint_main_2", 255) or {0, 0, 0, 0},
        input_text = mod:get("input_text_vis") and get_hud_color("color_tint_main_1", 255) or {0, 0, 0, 0}
    }
    end

local function _get_player_unit()
    local plyr = Managers.player and Managers.player:local_player_safe(1)
    return plyr and plyr.player_unit
end
    
local function _is_cooldown_paused()
    local player_unit = _get_player_unit()
    if not player_unit then
        return
    end
    
    local ability_extension = ScriptUnit.extension(player_unit, "ability_system")
    if not ability_extension then
        return
    end
    
    if not ability_extension:is_cooldown_paused("combat_ability") then
        return nil
    end

    return ability_extension:is_cooldown_paused("combat_ability")
end

mod:hook_safe("HudElementPlayerAbility", "update", function(self)
    local widget = self._widgets_by_name and self._widgets_by_name["ability"]
    if not widget then 
        return 
    end

    local cooldown_paused = _is_cooldown_paused()
    local on_cooldown = self._on_cooldown
    local uses_charges = self._uses_charges
    local has_charges_left = self._has_charges_left
    --if cooldown paused, pass new argument, otherwise pass original arguments
    if cooldown_paused then
		self:_set_widget_state_colors(cooldown_paused)
        else 
            self:_set_widget_state_colors(on_cooldown, uses_charges, has_charges_left)
	end     
end)

mod:hook_safe("HudElementPlayerAbility", "_set_widget_state_colors", function(self)
    local is_paused = _is_cooldown_paused()
    local source_colors = nil
    if not is_paused then
        return
    end 
    if is_paused then
        source_colors = AbilitySettings.cooldown_paused_colors
    end
    local widgets_by_name = self._widgets_by_name
    local widget = widgets_by_name.ability

    local style = widget.style

	for pass_id, pass_style in pairs(style) do
		local source_color = source_colors[pass_id]

		if source_color then
			ColorUtilities.color_copy(source_color, pass_style.color or pass_style.text_color)
		end
	end
end)

mod.on_enabled = function ()
    mod.register_colors()
end

mod.on_setting_changed = function(setting_id)
    if  setting_id:match("^cooldown_") or 
        setting_id:match("^active_") or
        setting_id:match("^has_") or
        setting_id:match("^out_of_") or
        setting_id:match("^show_") or
        setting_id:match("^input_") then
        mod.register_colors()
    end
end






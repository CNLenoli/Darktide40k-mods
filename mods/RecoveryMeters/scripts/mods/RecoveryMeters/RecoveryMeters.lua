local mod = get_mod("RecoveryMeters")
local UISettings = require("scripts/settings/ui/ui_settings")
local UIWidget = require("scripts/managers/ui/ui_widget")
local FixedFrame = require("scripts/utilities/fixed_frame")

mod.hud_settings = {
    reverse = false,
    stamina_updated = false,
    stamina = true,
    stamina_size = { 212, 4 },
    stamina_offset = { 0, 4 },
    stamina_align = "left",
    stamina_full_color = Color["ui_red_light"](255, true),
    stamina_empty_color = Color["ui_green_light"](255, true),
    dodge = true,
    dodge_updated = false,
    dodge_size = { 212, 4 },
    dodge_offset = { 0, 3 },
    dodge_align = "left",
    dodge_full_color = Color["ui_red_light"](255, true),
    dodge_empty_color = Color["ui_green_light"](255, true),
    dodge_show_cooldown = true,
}

function update_settings()
    mod.hud_settings.reverse = mod:get("reverse")
    mod.hud_settings.stamina_updated = false
    mod.hud_settings.stamina = mod:get("stamina")
    mod.hud_settings.stamina_size[1] = mod:get("stamina_width")
    mod.hud_settings.stamina_size[2] = mod:get("stamina_height")
    mod.hud_settings.stamina_offset[1] = mod:get("stamina_offset_x")
    mod.hud_settings.stamina_offset[2] = mod:get("stamina_offset_y")
    mod.hud_settings.stamina_align = mod:get("stamina_align")
    mod.hud_settings.stamina_full_color = Color[mod:get("stamina_full_color")](255, true)
    mod.hud_settings.stamina_empty_color = Color[mod:get("stamina_empty_color")](255, true)
    mod.hud_settings.dodge_updated = false
    mod.hud_settings.dodge = mod:get("dodge")
    mod.hud_settings.dodge_size[1] = mod:get("dodge_width")
    mod.hud_settings.dodge_size[2] = mod:get("dodge_height")
    mod.hud_settings.dodge_offset[1] = mod:get("dodge_offset_x")
    mod.hud_settings.dodge_offset[2] = mod:get("dodge_offset_y")
    mod.hud_settings.dodge_align = mod:get("dodge_align")
    mod.hud_settings.dodge_full_color = Color[mod:get("dodge_full_color")](255, true)
    mod.hud_settings.dodge_empty_color = Color[mod:get("dodge_empty_color")](255, true)
    mod.hud_settings.dodge_show_cooldown = mod:get("dodge_show_cooldown")
end

update_settings()

mod.on_setting_changed = function()
    update_settings()
end

mod:hook_require(
	"scripts/ui/hud/elements/blocking/hud_element_stamina_definitions",
	function(instance)
        instance.widget_definitions.recover_time = UIWidget.create_definition({
            {
                style_id = "progress",
                pass_type = "rect",
                style = {
                    color = { 255, 255, 100, 100 },
                    vertical_alignment = "top",
                    horizontal_alignment = mod.hud_settings.stamina_align or "left",
                    drop_shadow = true,
                    size = mod.hud_settings.stamina_size,
                    offset = mod.hud_settings.stamina_offset,
                },
                visibility_function = function(_content, _style)
                    return mod.hud_settings.stamina
                end,
            },
        }, "gauge")
	end
)

mod:hook_require(
	"scripts/ui/hud/elements/dodge_counter/hud_element_dodge_counter_definitions",
	function(instance)
        instance.widget_definitions.recover_time = UIWidget.create_definition({
            {
                style_id = "progress",
                pass_type = "rect",
                style = {
                    color = { 255, 255, 100, 100 },
                    vertical_alignment = "top",
                    horizontal_alignment = mod.hud_settings.dodge_align or "left",
                    drop_shadow = true,
                    size = mod.hud_settings.dodge_size,
                    offset = mod.hud_settings.dodge_offset,
                },
                visibility_function = function(_content, _style)
                    return mod.hud_settings.dodge
                end,
            },
        }, "gauge")
	end
)

local color_lerp = function(from, to, t)
	return {
        math.lerp(from[1], to[1], t),
        math.lerp(from[2], to[2], t),
        math.lerp(from[3], to[3], t),
        math.lerp(from[4], to[4], t)
    }
end

local progress_size_color = function(progress, cooldown, base_size, empty_color, full_color, force_full)
	local t_max = cooldown or 1
	if (progress >= t_max and not force_full) then
		return
	end
	local t = ((not force_full) and math.clamp(progress / t_max, 0, 1)) or 0
    if not mod.hud_settings.reverse then
        t = 1 - t
    end

	return { base_size[1] * t, base_size[2] }, color_lerp(empty_color, full_color, t)
end

mod:hook_safe("HudElementStamina", "update", function(self, dt, t, ui_renderer, render_settings, input_service)
    self._widgets_by_name.recover_time.style.progress.size = ZERO_SIZE
    local parent = self._parent
    local player_extensions = parent:player_extensions()
    if not mod.hud_settings.stamina_updated then
        self._widgets_by_name.recover_time.style.progress.offset = mod.hud_settings.stamina_offset or ZERO_SIZE
        self._widgets_by_name.recover_time.style.progress.horizontal_alignment = mod.hud_settings.stamina_align or "left"
        mod.hud_settings.stamina_updated = true
    end
    if player_extensions then
        local unit_data_extension = player_extensions.unit_data
        local archetype = unit_data_extension:archetype()
        local base_stamina_template = archetype and archetype.stamina

        if unit_data_extension and base_stamina_template then
            local stamina_component = unit_data_extension:read_component("stamina")
            local buff_extension = ScriptUnit.has_extension(unit_data_extension._unit, "buff_system")
            local stat_buffs = buff_extension and buff_extension:stat_buffs()
            local regen_stat = stat_buffs and stat_buffs.stamina_regeneration_delay or 0
            local stamina_regen_delay = base_stamina_template.regeneration_delay + regen_stat
		    local gameplay_t = Managers.time:time("gameplay")
            local stam_progress = gameplay_t - stamina_component.last_drain_time
            local block_component = unit_data_extension:read_component("block")
			local sprint_component = unit_data_extension:read_component("sprint_character_state")
            local is_blocking = block_component and block_component.is_blocking
            local is_sprinting = sprint_component and sprint_component.is_sprinting
            local progress_size, progress_color =
                progress_size_color(
                    stam_progress,
                    stamina_regen_delay,
                    mod.hud_settings.stamina_size,
                    mod.hud_settings.stamina_empty_color,
                    mod.hud_settings.stamina_full_color,
                    stamina_component.current_fraction < 1 and (is_sprinting))
            self._widgets_by_name.recover_time.style.progress.size = progress_size or ZERO_SIZE
            self._widgets_by_name.recover_time.style.progress.color = progress_color or Color.text_default(0, true)
        end
    end
end)

mod:hook_safe("HudElementDodgeCounter", "update", function(self, dt, t, ui_renderer, render_settings, input_service)
    self._widgets_by_name.recover_time.style.progress.size = ZERO_SIZE
    local parent = self._parent
    local player_extensions = parent:player_extensions()
    if not mod.hud_settings.dodge_updated then
        self._widgets_by_name.recover_time.style.progress.offset = mod.hud_settings.dodge_offset or ZERO_SIZE
        self._widgets_by_name.recover_time.style.progress.horizontal_alignment = mod.hud_settings.dodge_align or "left"
        mod.hud_settings.dodge_updated = true
    end
    if player_extensions then
        local unit_data_extension = player_extensions.unit_data
        local archetype = unit_data_extension and unit_data_extension:archetype()
        local base_dodge_template = archetype and archetype.dodge
        local dodge_state_component = unit_data_extension:read_component("dodge_character_state")
        local gameplay_t = FixedFrame.get_latest_fixed_time()

        if base_dodge_template and dodge_state_component then
            local next_cooldown_time = dodge_state_component.consecutive_dodges_cooldown
			local movement_state_component = unit_data_extension:read_component("movement_state")
			local is_sliding = movement_state_component and movement_state_component.method == "sliding"
			local is_dodging = movement_state_component and movement_state_component.is_dodging
            local already_dodging = is_sliding or is_dodging
            if next_cooldown_time > gameplay_t then
                if (self._recovery_bar_next_dodge_cooldown or 0) < next_cooldown_time then
                    self._recovery_bar_next_dodge_cooldown = next_cooldown_time
                    self._recovery_bar_start_cooldown_time = gameplay_t
                end
                if not already_dodging and self._recovery_bar_was_dodging then
                    self._recovery_bar_start_cooldown_time = gameplay_t
                end
            end
            self._recovery_bar_was_dodging = already_dodging
            local dodge_time = self._recovery_bar_start_cooldown_time or 0
            local dodge_cooldown = next_cooldown_time - dodge_time
            local dodge_cooldown_progress = gameplay_t - dodge_time
            local progress_size, progress_color =
                progress_size_color(
                    dodge_cooldown_progress,
                    dodge_cooldown,
                    mod.hud_settings.dodge_size,
                    mod.hud_settings.dodge_empty_color,
                    mod.hud_settings.dodge_full_color,
                    mod.hud_settings.dodge_show_cooldown and already_dodging and dodge_state_component.consecutive_dodges)
            self._widgets_by_name.recover_time.style.progress.size = progress_size or ZERO_SIZE
            self._widgets_by_name.recover_time.style.progress.color = progress_color or Color.text_default(0, true)
        end
    end
end)

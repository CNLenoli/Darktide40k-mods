local mod = get_mod("heretical_idol_marker")
local HereticalIdolTemplate = mod:io_dofile("heretical_idol_marker/scripts/mods/heretical_idol_marker/heretical_idol_marker_template")
local HudElementWorldMarkers = require("scripts/ui/hud/elements/world_markers/hud_element_world_markers")
local HUDElementInteractionSettings = require("scripts/ui/hud/elements/interaction/hud_element_interaction_settings")
local DestructibleExtension = require("scripts/extension_systems/destructible/destructible_extension")
local UIWidget = require("scripts/managers/ui/ui_widget")

mod.heretical_idols = {}
mod._world_markers_list = {}

-- FoundYa Compatibility (Adds relevant marker categories and uses FoundYa distances instead.)
local FoundYa = get_mod("FoundYa")
mod.on_all_mods_loaded = function()
    FoundYa = get_mod("FoundYa") -- grab again incase of load order issues
end

mod.get_max_distance = function()
    local max_distance = mod:get("max_distance")

    -- foundya Compatibility
    if FoundYa ~= nil then
        max_distance = FoundYa:get("max_distance_penance") or mod:get("max_distance") or 30
    end

    if max_distance == nil then
        max_distance = mod:get("max_distance") or 30
    end

    return max_distance
end

mod:hook_safe(
    CLASS.DestructibleExtension, "set_collectible_data", function(self, data)
        mod.add_heretical_idol_marker(self, data.unit, data.section_id)
        self._owner_system:enable_update_function(self.__class_name, "update", data.unit, self)

    end
)

mod:hook_safe(
    CLASS.HudElementWorldMarkers, "init", function(self)
        -- add new marker template to templates table
        self._marker_templates[HereticalIdolTemplate.name] = HereticalIdolTemplate

        mod.current_heretical_idol_markers = {}
    end
)

mod:hook_safe(
    CLASS.HudElementWorldMarkers, "update", function(self)
        for _, marker in pairs(self._markers) do
            if marker.type == "heretical_idol" then
                mod.update_marker_icon(self, marker)
            end
        end
    end
)

DestructibleExtension.update = function(self, unit, dt, t)

    if self._timer_to_despawn then
        self._timer_to_despawn = self._timer_to_despawn - dt
        self._timer_to_despawn = math.max(self._timer_to_despawn, 0)

        if self._timer_to_despawn == 0 then
            -- self._owner_system:disable_update_function(self.__class_name, "update", self._unit, self)
            Managers.state.unit_spawner:mark_for_deletion(unit)
        end
    end
end

DestructibleExtension._cb_world_markers_list_request = function(self, world_markers)
    self._world_markers_list = world_markers
end

mod:hook_safe(
    CLASS.DestructibleExtension, "update", function(self, unit, dt, t)
        if self._collectible_data then
            if self._collectible_data.unit and self._collectible_data.section_id then
                mod.add_heretical_idol_marker(self, self._collectible_data.unit, self._collectible_data.section_id)
            end
        end
    end
)

DestructibleExtension._add_damage = function(self, damage_amount, attack_direction, force_destruction, attacking_unit)
    Managers.event:trigger("request_world_markers_list", callback(self, "_cb_world_markers_list_request"))

    local destruction_info = self._destruction_info
    local unit = self._unit
    local current_stage_index = destruction_info.current_stage_index

    if current_stage_index > 0 and damage_amount > 0 then
        local health_after_damage
        local health_extension = ScriptUnit.has_extension(unit, "health_system")

        if health_extension and self._use_health_extension_health then
            health_after_damage = health_extension:current_health()
        else
            health_after_damage = destruction_info.health - damage_amount
        end

        destruction_info.health = math.max(0, health_after_damage)

        if health_after_damage <= 0 then

            if self._collectible_data then
                if self._collectible_data.unit and self._collectible_data.section_id then
                    mod.remove_heretical_idol_marker(self, self._collectible_data.unit, self._collectible_data.section_id)
                end
            end

            self:_dequeue_stage(attack_direction, false)

            if self._collectible_data then
                local collectibles_manager = Managers.state.collectibles

                collectibles_manager:collectible_destroyed(self._collectible_data, attacking_unit)
            end
        elseif self._is_server then
            Unit.flow_event(unit, "lua_damage_taken")

            local is_level_unit, unit_id = Managers.state.unit_spawner:game_object_id_or_level_index(unit)

            Managers.state.game_session:send_rpc_clients("rpc_destructible_damage_taken", unit_id, is_level_unit)
        end
    end
end

mod.get_marker_pickup_type_by_unit = function(marker_unit)
    if not marker_unit then
        return
    end
    return Unit.get_data(marker_unit, "pickup_type")
end

mod.current_heretical_idol_markers = {}

mod.add_heretical_idol_marker = function(self, unit, section_id)

    HereticalIdolTemplate.section_id = section_id
    local marker_type = HereticalIdolTemplate.name

    local unit = unit

    if section_id then
        if Unit.alive(unit) then
            if mod.current_heretical_idol_markers[section_id] == nil then
                Managers.event:trigger("add_world_marker_unit", marker_type, unit)
                mod.current_heretical_idol_markers[section_id] = unit
            end
        end
    end
end

mod.remove_heretical_idol_marker = function(self, unit, section_id)

    for _, marker in pairs(self._world_markers_list) do
        if marker.type and marker.type == "heretical_idol" then
            if marker.template.section_id and marker.template.section_id == section_id then
                Managers.event:trigger("remove_world_marker", marker.id)
            end
        end
    end

end

mod.update_marker_icon = function(self, marker)

    if marker then
        local max_distance = mod.get_max_distance()

        if marker.type and marker.type == "heretical_idol" then
            marker.widget.content.icon = "content/ui/materials/hud/interactions/icons/enemy"
            marker.widget.style.icon.color = {255, mod:get("icon_colour_R"), mod:get("icon_colour_G"), mod:get("icon_colour_B")}
            marker.widget.style.ring.color = Color.citadel_stormhost_silver(nil, true)
            marker.widget.style.background.color = Color.citadel_abaddon_black(nil, true)
            marker.template.check_line_of_sight = mod:get("require_line_of_sight")

            marker.template.screen_clamp = mod:get("keep_on_screen")
            marker.block_screen_clamp = false

            marker.widget.content.is_clamped = false

            -- foundya Compatibility
            if FoundYa ~= nil then
                marker.__foundya_marker_category = "penance"
            end

            -- set scale
            local scale_settings = {}
            scale_settings["scale_from"] = mod:get("min_size") or 0.4
            scale_settings["scale_to"] = mod:get("max_size") or 1
            scale_settings["distance_max"] = 15
            scale_settings["distance_min"] = 1
            scale_settings["easing_function"] = math.easeCubic
            marker.scale = mod._get_scale(self, scale_settings, marker.distance) or 1
            mod._apply_scale(self, marker.widget, marker.scale)

            local max_spawn_distance_sq = max_distance * max_distance
            HUDElementInteractionSettings.max_spawn_distance_sq = max_spawn_distance_sq

            marker.template.max_distance = max_distance
            marker.template.fade_settings.distance_max = max_distance
            marker.template.fade_settings.distance_min = marker.template.max_distance - marker.template.evolve_distance * 2

            if mod:get("require_line_of_sight") == true then
                if marker.widget.content.line_of_sight_progress == 1 then
                    if marker.widget.content.is_inside_frustum then
                        marker.widget.alpha_multiplier = mod:get("alpha")
                    else
                        marker.widget.alpha_multiplier = 0
                    end
                end
            else
                if marker.widget.content.is_inside_frustum then
                    marker.widget.alpha_multiplier = mod:get("alpha")
                else
                    marker.widget.alpha_multiplier = 0
                end
            end
        end
    end

end

mod._get_scale = function(self, scale_settings, distance)

    if distance and scale_settings then
        local easing_function = scale_settings.easing_function

        if distance > scale_settings.distance_max then
            return scale_settings.scale_from
        elseif distance < scale_settings.distance_min then
            return scale_settings.scale_to
        else
            local distance_fade_fraction = 1 - (distance - scale_settings.distance_min) / (scale_settings.distance_max - scale_settings.distance_min)
            local eased_distance_scale_fraction = easing_function and easing_function(distance_fade_fraction) or distance_fade_fraction
            local adjusted_fade = scale_settings.scale_from + eased_distance_scale_fraction * (scale_settings.scale_to - scale_settings.scale_from)

            return adjusted_fade
        end
    else
        return 1   
    end
end

mod._apply_scale = function(self, widget, scale)

    if widget and scale then

        local style = widget.style
        local lerp_multiplier = 0.2

        for _, pass_style in pairs(style) do
            local default_size = pass_style.default_size

            if default_size then
                local current_size = pass_style.area_size or pass_style.texture_size or pass_style.size

                current_size[1] = math.lerp(current_size[1], default_size[1] * scale, lerp_multiplier)
                current_size[2] = math.lerp(current_size[2], default_size[2] * scale, lerp_multiplier)
            end

            local default_offset = pass_style.default_offset

            if default_offset then
                local offset = pass_style.offset

                offset[1] = math.lerp(offset[1], default_offset[1] * scale, lerp_multiplier)
                offset[2] = math.lerp(offset[2], default_offset[2] * scale, lerp_multiplier)
            end

            local default_pivot = pass_style.default_pivot

            if default_pivot then
                local pivot = pass_style.pivot

                pivot[1] = math.lerp(pivot[1], default_pivot[1] * scale, lerp_multiplier)
                pivot[2] = math.lerp(pivot[2], default_pivot[2] * scale, lerp_multiplier)
            end
        end
    end
end

HudElementWorldMarkers._get_scale = function(self, scale_settings, distance)

    if distance and scale_settings then
        local easing_function = scale_settings.easing_function

        if distance > scale_settings.distance_max then
            return scale_settings.scale_from
        elseif distance < scale_settings.distance_min then
            return scale_settings.scale_to
        else
            local distance_fade_fraction = 1 - (distance - scale_settings.distance_min) / (scale_settings.distance_max - scale_settings.distance_min)
            local eased_distance_scale_fraction = easing_function and easing_function(distance_fade_fraction) or distance_fade_fraction
            local adjusted_fade = scale_settings.scale_from + eased_distance_scale_fraction * (scale_settings.scale_to - scale_settings.scale_from)

            return adjusted_fade
        end
    else
        return 1   
    end
end

HudElementWorldMarkers._get_fade = function(self, fade_settings, distance)
    if fade_settings and distance then
        local easing_function = fade_settings.easing_function
        local return_value

        if distance > fade_settings.distance_max then
            return_value = fade_settings.fade_from
        elseif distance < fade_settings.distance_min then
            return_value = fade_settings.fade_to
        else
            local distance_fade_fraction = 1 - (distance - fade_settings.distance_min) / (fade_settings.distance_max - fade_settings.distance_min)
            local eased_distance_fade_fraction = easing_function(distance_fade_fraction)
            local adjusted_fade = fade_settings.fade_from + eased_distance_fade_fraction * (fade_settings.fade_to - fade_settings.fade_from)

            return_value = adjusted_fade
        end

        if fade_settings.invert then
            return 1 - return_value
        else
            return return_value
        end
    else
        return 1   
    end
end

HudElementWorldMarkers._draw_markers = function(self, dt, t, input_service, ui_renderer, render_settings)
    local camera = self._camera

    if camera then
        local markers_by_type = self._markers_by_type

        for marker_type, markers in pairs(markers_by_type) do
            for i = 1, #markers do
                local marker = markers[i]
                local draw = marker.draw

                if marker.type == "heretical_idol" then
                    --mod:dump(marker, "MARKER")
                end

                if draw then
                    local widget = marker.widget
                    local content = widget.content
                    local distance = content.distance
                    local template = marker.template
                    local scale_settings = template.scale_settings
                    local fade_settings = template.fade_settings

                    if scale_settings then
                        marker.scale = self:_get_scale(scale_settings, distance)

                        local new_scale = marker.ignore_scale and 1 or marker.scale

                        self:_apply_scale(widget, new_scale)
                    end

                    local alpha_multiplier = 1

                    if fade_settings and not marker.block_fade_settings and distance then
                        alpha_multiplier = self:_get_fade(fade_settings, distance)
                    end

                    if draw then
                        local previous_alpha_multiplier = widget.alpha_multiplier

                        widget.alpha_multiplier = (previous_alpha_multiplier or 1) * alpha_multiplier

                        UIWidget.draw(widget, ui_renderer)

                        widget.alpha_multiplier = previous_alpha_multiplier
                    end
                end
            end
        end
    end
end

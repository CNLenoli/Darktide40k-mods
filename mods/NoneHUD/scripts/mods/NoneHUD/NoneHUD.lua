-- @Author: 我是派蒙啊
-- @Date:   2024-11-04 09:42:07
-- @Last Modified by:   我是派蒙啊
-- @Last Modified time: 2024-11-04 11:30:43
local mod = get_mod("NoneHUD")
mod.settings = mod:persistent_table("settings")
mod.settings["hide_hud"] = mod:get("hide_hud")

local update_visibility = function(self)
    local ui_renderer = self._ui_renderer
    local visibility_groups = self._visibility_groups
    local num_visibility_groups = #visibility_groups
    local elements_hud_retained_mode_lookup = self._elements_hud_retained_mode_lookup

    for i = 1, num_visibility_groups do
        local visibility_group = visibility_groups[i]
        local group_name = visibility_group.name
        local validation_function = visibility_group.validation_function
        local is_valid = not validation_function or validation_function(self)

        if is_valid then
            if group_name ~= self._current_group_name then
                local elements_array = self._elements_array
                local currently_visible_elements = self._currently_visible_elements
                local visible_elements = visibility_group.visible_elements

                for j = 1, #elements_array do
                    local element = elements_array[j]
                    local element_name = element.__class_name
                    -- print(element_name);
                    -- mod:echo("element_name: " .. element_name)
                    local status = (not mod.settings["hide_hud"]) and visible_elements
                        and visible_elements[element_name] or false
                    -- local status = visible_elements and visible_elements[element_name] or false
                    local use_retained_mode = elements_hud_retained_mode_lookup[element_name]

                    if element.set_visible then
                        element:set_visible(status, ui_renderer, use_retained_mode)
                    end

                    currently_visible_elements[element_name] = status
                end

                self._current_group_name = group_name
            end
            break
        end
    end
    -- self:draw()
end

mod.on_setting_changed = function(setting_id)
    mod.settings[setting_id] = mod:get(setting_id)
end

mod.toggle_hud = function()
    local hide_hud = not mod:get("hide_hud")
    mod:set("hide_hud", hide_hud)
    mod.settings["hide_hud"] = hide_hud
end

mod:hook_require("scripts/managers/ui/ui_hud", function(UIHUD)
    mod:hook(UIHUD, "_update_element_visibility", function(func, self)
        update_visibility(self)
    end)
end)

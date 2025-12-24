local mod = get_mod("TempBuffFix")

mod:hook("HudElementPlayerBuffs", "_get_available_widget", function(func, self)
    local widget = func(self)
    if not widget then 
        --mod:echo("caught buff issue")
        return self._buff_widgets_array[1]
    end
    return widget
end)

-- Prevent crash in warp_fire stop_func when a target blackboard is missing (e.g. special enemies without perception).
mod:hook_require("scripts/settings/buff/weapon_buff_templates", function(templates)
    local warp_fire = templates and templates.warp_fire
    if not warp_fire or type(warp_fire.stop_func) ~= "function" then
        return
    end

    local broadphase_results = {}
    local WARPFIRE_SPREAD_RULE = "psyker_spread_warpfire_on_kill"
    local function get_fixed_time_fallback()
        local fixed = rawget(_G, "FixedFrame")
        if fixed and fixed.get_latest_fixed_time then
            local ok, t = pcall(fixed.get_latest_fixed_time)
            if ok and t then
                return t
            end
        end
        local time_manager = Managers.time
        if time_manager and time_manager.time then
            local ok, t = pcall(time_manager.time, time_manager, "gameplay")
            if ok and t then
                return t
            end
        end
        return 0
    end

    warp_fire.stop_func = function(template_data, template_context)
        local stacks_to_share = template_data.stacks_on_death
        if not stacks_to_share or stacks_to_share <= 0 then
            return
        end

        local owner_unit = template_context.owner_unit
        local talent_extension = owner_unit and ScriptUnit.has_extension(owner_unit, "talent_system")
        if not (talent_extension and talent_extension:has_special_rule(WARPFIRE_SPREAD_RULE)) then
            return
        end

        local broadphase_system = Managers.state.extension and Managers.state.extension:system("broadphase_system")
        local side_system = Managers.state.extension and Managers.state.extension:system("side_system")
        local side = side_system and side_system.side_by_unit and side_system.side_by_unit[owner_unit]
        if not (broadphase_system and side) then
            return
        end

        local victim_unit = template_context.unit
        if not (victim_unit and Unit.alive(victim_unit)) then
            return
        end

        local position = Unit.world_position(victim_unit, 1)
        local enemy_side_names = side:relation_side_names("enemy")
        local broadphase = broadphase_system.broadphase
        local num_results = broadphase and broadphase.query(broadphase, position, 5, broadphase_results, enemy_side_names) or 0

        if num_results <= 0 then
            return
        end

        local i = 1
        local num_invalid = 0

        while stacks_to_share > 0 do
            local target_unit = broadphase_results[i]
            local valid = false

            if HEALTH_ALIVE[target_unit] then
                local unit_data_ext = ScriptUnit.has_extension(target_unit, "unit_data_system")
                local enemy_breed = unit_data_ext and unit_data_ext:breed()

                if enemy_breed and enemy_breed.tags and enemy_breed.tags.witch then
                    local blackboard = BLACKBOARDS and BLACKBOARDS[target_unit]
                    local perception = blackboard and blackboard.perception
                    if perception and perception.aggro_state == "aggroed" then
                        valid = true
                    end
                elseif enemy_breed then
                    valid = true
                end

                if valid then
                    local buff_extension = ScriptUnit.has_extension(target_unit, "buff_system")
                    if buff_extension and buff_extension:current_stacks("warp_fire") < template_data.stacks_on_death then
                        local t = get_fixed_time_fallback()
                        buff_extension:add_internally_controlled_buff("warp_fire", t, "owner_unit", owner_unit)
                        stacks_to_share = stacks_to_share - 1
                    else
                        valid = false
                    end
                end
            end

            if not valid then
                num_invalid = num_invalid + 1
                if num_invalid >= num_results then
                    break
                end
            end

            i = (i == num_results) and 1 or (i + 1)
        end
    end
end)

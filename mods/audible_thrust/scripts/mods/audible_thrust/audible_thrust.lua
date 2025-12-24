--My first mod :) Audible Thrust!
--created by demba
--shoutout to seph(dracade) on nexus B]

local mod = get_mod("audible_thrust")
local once = false
local CurrentThrustStacks = 0
local playSound = function(soundfile)
    local world = Managers.world:world("level_world")
    local wwise_world = Managers.world:wwise_world(world)
    WwiseWorld.trigger_resource_event(wwise_world, soundfile)
end

mod:hook_safe("SteppedStatBuff", "update_stat_buffs", function(self, current_stat_buffs, t)
    local buffsData = self._template_context.buff_extension._buffs
    for index, value in ipairs(buffsData) do
        local name = buffsData[index]._template.name
        
        -- Clean up the name by removing any leading/trailing whitespace or hidden characters
        name = name:match("^%s*(.-)%s*$")  -- Remove leading/trailing whitespace
        name = name:gsub("\n", "")         -- Remove newline characters
        name = name:gsub("\r", "")         -- Remove carriage return characters
        name = name:gsub("\t", "")         -- Remove tab characters
        name = name:gsub("\0", "")         -- Remove null characters (if any)

        -- Manually exclude the "ogryn_windup_increases_power_parent" string
        -- If the name is exactly "ogryn_windup_increases_power_parent", skip this iteration
        if name == "ogryn_windup_increases_power_parent" then
            -- Skipping this entry and continuing the loop
            return
        end

        -- Check if the name contains "windup_increases_power_child"
        if string.find(name, "windup_increases_power_child") ~= nil then
            -- Proceed with the logic for playing sound
            local count = buffsData[index]._template_context.stack_count - 1
            -- Get Stack Count
            if CurrentThrustStacks ~= count then 
                -- Play sound based on current thrust stack count
                if count == 1 and mod:get("thrust1") then playSound(mod:get("thrust_stack1_sound")) end
                if count == 2 and mod:get("thrust2") then playSound(mod:get("thrust_stack2_sound")) end
                if count == 3 and mod:get("thrust3") then playSound(mod:get("thrust_stack3_sound")) end
                --mod:echo(buffsData[index]._template_context.stack_count)
                --mod:echo(mod:get("thrust_stack_sound"))
                CurrentThrustStacks = count
            end
        end
    end
end)

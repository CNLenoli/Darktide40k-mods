--audible_ability_recharge
--created by demba

local mod = get_mod("audible_ability_recharge")
local once = false
local playSound = function(soundfile)
    local world = Managers.world:world("level_world")
    local wwise_world = Managers.world:wwise_world(world)
    WwiseWorld.trigger_resource_event(wwise_world, soundfile)
end
local recharged = false
mod:hook("PlayerUnitAbilityExtension", "remaining_ability_cooldown", function(f, s, ability_type, ...)
    local remaining_time = f(s, ability_type, ...)
    -- mod:echo(remaining_time)
    if remaining_time <= 0 and not recharged then 
        -- Ability recharged
        recharged = true
        --mod:echo("RECHARGED")
        local r = s.remaining_ability_charges(s, ability_type)
        if r == 1 then playSound(mod:get("ability_charge_1_sound"))
        elseif r == 2 then playSound(mod:get("ability_charge_2_sound")) end
        --mod:echo(s.remaining_ability_charges(s, ability_type))
    elseif remaining_time > 0 and recharged then
        recharged = false
    end
    return remaining_time
end)

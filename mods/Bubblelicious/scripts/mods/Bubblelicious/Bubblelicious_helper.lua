local mod = get_mod("Bubblelicious")

mod:io_dofile("Bubblelicious/scripts/mods/Bubblelicious/Bubblelicious_audio")

mod.helper = {}

mod.helper.debug_print_table = function(table, condition)
	for a, b in pairs(table) do
		if condition == nil then
			mod:echo(string.format("%s = %s", a, b))
		elseif condition == true then
			mod.helper.cprint(string.format("%s = %s", a, b), true)
		elseif condition == false then
			mod.helper.cprint(string.format("%s = %s", a, b))
		end
	end
end

mod.helper.cprint = function(str, good)
	if good then
		mod:echo(string.format("{#color(0,255,0,255)}%s{#reset()}", str))
	else
		mod:echo(string.format("{#color(255,0,0,255)}%s{#reset()}", str))
	end
end


mod.helper.get_player_class = function() return (Managers.player:local_player(1):profile().archetype.name) end

mod.helper.player_is_psyker = function()
    return mod.helper.get_player_class() == "psyker"
end

mod.helper.player_is_in_hub = function()
	if Managers and Managers.state and Managers.state.game_mode and
	   Managers.state.game_mode.game_mode_name
	then
		return Managers.state.game_mode:game_mode_name() == "hub"
	end

	return true
end


mod.helper.play_shield_failing_voiceline = function()
	if not mod.helper.player_is_psyker then return end --early exit. don't play vo if not psyker

	-- Thanks to Norkkom (SanctionedPsyker) for this on-demand audio playback procedure
    local world = Managers.ui:world()
    local wwise_world = Managers.world:wwise_world(world)
    local player_unit = Managers.player:local_player_safe(1) and Managers.player:local_player_safe(1).player_unit

    if player_unit then
		local source_id = wwise_world:make_auto_source(player_unit, 1)
		local soundfile = "wwise/externals/" .. mod.voicelines.get_random_voice_line()
		local sfx = "wwise/events/vo/play_sfx_es_player_vo"
		local priority = "es_vo_prio_1"

		wwise_world:trigger_resource_external_event(sfx, priority, soundfile, 4, source_id)
    end
end
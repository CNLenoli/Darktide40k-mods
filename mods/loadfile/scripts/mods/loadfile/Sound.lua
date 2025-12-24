local mod = get_mod("loadfile")

-- Generic 2D sound event
local sound_event = "ui/play_ui_npc_interacts_marks_vendor_enter"

-- Dialogue sound event
local dialogue_event = "loc_shipmistress_a__hub_interact_likes_character_01"
local dialogue_sound_event = "wwise/events/vo/play_sfx_es_npc_vo"
local dialogue_sound_source = "es_npc_vo"

local sound_event_base = "wwise/events/"
local external_source_base = "wwise/externals/"

local sound_event_path = sound_event_base .. sound_event
local dialogue_file_path = external_source_base .. dialogue_event

mod.playing_ids = mod.playing_ids or {}

-- FUNCTIONS

local function get_player()
  local player_manager = Managers and Managers.player
  local player = player_manager and Network and player_manager:local_player(1)
  
  return player
end

local function get_player_unit(player)
  local player = player or get_player()
  local player_unit = player and player:unit_is_alive() and player.player_unit
  
  return player_unit
end

local function get_dialogue_extension()
  local player_unit = get_player_unit()
  if player_unit then
    local dialogue_extension = ScriptUnit.has_extension(player_unit, "dialogue_system")
    if dialogue_extension then
      return dialogue_extension
    else
      mod:echo("No dialogue extension found!")
    end
  end
end

local function play_sound_event()
  mod:echo("Playing " .. sound_event)
  local playing_id, source_id = Managers.ui:play_2d_sound(sound_event_path)
  if playing_id then
    mod.playing_ids[playing_id] = true
  end
end

local function play_dialogue_event()
  local world = Managers.world:world("level_world")
  local wwise_world = Managers.world:wwise_world(world)
  local wwise_sound_source = wwise_world:make_auto_source(get_player_unit(), 1)
  
  mod:echo("Playing " .. dialogue_file_path)
  local playing_id, source_id = wwise_world:trigger_resource_external_event(dialogue_sound_event, dialogue_sound_source, dialogue_file_path, 4, wwise_sound_source)
  if playing_id then
    mod.playing_ids[playing_id] = true
  end
end

local function stop_sound_events()
  mod:echo("Stopping sound events")
  for playing_id, val in pairs(mod.playing_ids) do
    if val then
      Managers.ui:stop_2d_sound(playing_id)
      mod.playing_ids[playing_id] = nil
    end
  end
end

--play_sound_event()
play_dialogue_event()
--stop_sound_events()


--[[
┌───────────────────────────────────────────────────────────────────────────────────────────┐
│ Mod Name: Aura		                                                                    │
│ Mod Description: Provides a customizable light aura around the player.			        │
│ Mod Author: Seph (Steam: Concoction of Constitution)                                      │
└───────────────────────────────────────────────────────────────────────────────────────────┘
--]]


local mod = get_mod("Aura")




mod:hook("MoodHandler", "_blend_list", function(f, s, blend_list, moods_data)
	if mod:get("Filter") then 
		moods_data.last_wound.status = "active"
		moods_data.last_wound.entered_t = 1
	end
	return f(s, blend_list, moods_data)
end)

---------------------------
-- Code by Adspartan

local Promise = require("scripts/foundation/utilities/promise")
local MasterItems = require("scripts/backend/master_items")
local ItemPackage = require("scripts/foundation/managers/package/utilities/item_package")


mod.enable_light = function(self, light_unit)
	local light = Unit.light(light_unit, 1)

	if not light then
		return
	end
	Light.set_volumetric_intensity(light, 0.025)
	Light.set_casts_shadows(light, mod:get("Shadows"))
	Light.set_color_filter(light, Vector3(mod:get("R"),mod:get("G"),mod:get("B")))
    Light.set_type(light, "omni")
	-- Light.set_spot_reflector(light, true)
	Light.set_intensity(light, mod:get("Intensity")) --default 20
	Light.set_falloff_start(light, mod:get("FalloffStart")) --default 12
	Light.set_falloff_end(light, math.max(mod:get("FalloffEnd"), mod:get("FalloffStart"))) --default 12
	Light.set_enabled(light, true)
end

mod._loaded_packages = {}

mod.load_item_packages = function(self, item, callback)
	if not item then
		return
	end

	local dependencies = ItemPackage.compile_item_instance_dependencies(item, MasterItems.get_cached(), nil, nil)
	local loading_finished = {}
	for package_name, _ in pairs(dependencies) do
		dependencies[package_name] = true
		loading_finished[package_name] = false
		local load_id = Managers.package:load(package_name, "light_test", function()	loading_finished[package_name] = true	end, true)
		mod._loaded_packages[package_name] = mod._loaded_packages[package_name] or {}
		table.insert(mod._loaded_packages[package_name], load_id)
	end

	if callback then
		Promise.until_value_is_true(function()
			for package, is_loaded in pairs(loading_finished) do
				if is_loaded ~= true then
					return false
				end
			end

			return true
		end):next(callback())
	end
end


mod:hook("WwiseWorld","trigger_resource_event",function(func, s, file_path, ...)
    if file_path == "wwise/events/world/play_phys_metal_hollow_med" then return end
    return func(s, file_path, ...)
end)

mod.light_unit = nil
mod.spawn_light = function()
  local battery_item = MasterItems.get_item("content/items/luggable/battery_01_luggable")
	local world = Managers.world:world("level_world")
	local player = Managers.player:local_player_safe(1)
	local player_unit = player.player_unit
	mod.player_unit = player_unit
	local hand_node = Unit.node(player_unit, "j_head")

	mod:load_item_packages(battery_item,  function()
		local pos = Unit.world_position(player_unit, hand_node)
		local rot = Unit.world_rotation(player_unit, hand_node)

		mod.light_unit = World.spawn_unit(world, battery_item.base_unit, pos, rot)

		-- World.link_unit(world, mod.light_unit, 1, player_unit, hand_node)
		Unit.set_local_scale(mod.light_unit, 1, Vector3.one() * 0.001)
		mod:enable_light(mod.light_unit)
	end)
end

mod:command("light", "", function()
	mod:despawn_light()
	mod:spawn_light()
end)

mod.update = function()
	if mod.light_unit and Unit.is_valid(mod.player_unit) then
		local playerPos = Unit.local_position(mod.player_unit, 1)
		playerPos[3] = playerPos[3] + Unit.local_position(mod.player_unit, 33)[3] + 0.25
		Unit.set_local_position(mod.light_unit, 1, playerPos)
	end
end

local InputUtils = require("scripts/managers/input/input_utils")
local ChatManagerConstants = require("scripts/foundation/managers/chat/chat_manager_constants")
local ChannelTags = ChatManagerConstants.ChannelTag

local getChannel = function(channel_tag)
  local channels = Managers.chat:connected_chat_channels()
  if channels then
      for channel_handle, channel in pairs(channels) do
          if channel.tag == channel_tag then
              return channel, channel_handle
          end
      end
  end
end

mod:command("despawn_light", "", function() mod:despawn_light() end)

mod.despawn_light = function()
	if mod.light_unit and Unit.alive(mod.light_unit) then
		World.destroy_unit(Managers.world:world("level_world"), mod.light_unit)
	end

	mod.light_unit = nil
end

---------------------------

function mod.on_setting_changed()
	mod:set("FalloffEnd", math.max(mod:get("FalloffEnd"), mod:get("FalloffStart")))
	if mod.light_unit == nil or not Unit.is_valid(mod.light_unit) then mod:spawn_light() end
	if Unit.is_valid(mod.light_unit) then 
		local light = Unit.light(mod.light_unit, 1)

		if not light then
			return
		end
		Light.set_volumetric_intensity(light, 0.025)
		Light.set_casts_shadows(light, mod:get("Shadows"))
		Light.set_color_filter(light, Vector3(mod:get("R"),mod:get("G"),mod:get("B")))
		Light.set_type(light, "omni")
		-- Light.set_spot_reflector(light, true)
		Light.set_intensity(light, mod:get("Intensity")) --default 20
		Light.set_falloff_start(light, mod:get("FalloffStart")) --default 12
		Light.set_falloff_end(light, mod:get("FalloffEnd")) --default 12
		Light.set_enabled(light, true)
	end
end

function mod.on_unload()
	mod:despawn_light()
end

-- Respawn flashlight when weapon is switched, since flashlight is auto-despawned every time that happens
mod:hook_safe("ActionWield", "start", function(func, self, ...)
    -- mod:despawn_light()
    if mod.light_unit == nil or not Unit.is_valid(mod.light_unit) then mod:spawn_light() end
end)

mod:hook_safe("ActionRangedWield", "start", function(func, self, ...)
    -- mod:despawn_light()
    if mod.light_unit == nil or not Unit.is_valid(mod.light_unit) then mod:spawn_light() end
end)
 
 
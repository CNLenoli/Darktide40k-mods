local mod = get_mod("loot_dopamine")

local EventPickupUtils = {}

local EVENT_PICKUP_VALUES = {
	small = 1,
	medium = 5,
	large = 10,
}

local function get_active_event_id()
	local live_event_manager = Managers.live_event
	if not live_event_manager then
		return nil
	end
	
	return live_event_manager:active_event_id()
end

local function get_event_pickup_name(event_id, size)
	if not event_id then
		return nil
	end
	
	local live_event_manager = Managers.live_event
	local active_event = live_event_manager._events and live_event_manager._events[event_id]
	if not active_event then
		return nil
	end
	
	local template_name = active_event.template_name
	if not template_name then
		return nil
	end
	
	local Pickups = require("scripts/settings/pickup/pickups")
	
	local possible_names = {
		string.format("live_event_%s_01_pickup_%s", template_name, size),
		string.format("%s_01_pickup_%s", template_name, size),
	}
	
	for _, name in ipairs(possible_names) do
		if Pickups.by_name[name] then
			return name
		end
	end
	
	return nil
end

function EventPickupUtils.spawn_event_pickup(size, position, rotation, optional_pickup_name)
	size = size or "small"
	position = position or Vector3.zero()
	rotation = rotation or Quaternion.identity()
	
	local pickup_name = optional_pickup_name
	
	if not pickup_name then
		local event_id = get_active_event_id()
		pickup_name = get_event_pickup_name(event_id, size)
	end
	
	if not pickup_name then
		mod:error("Could not find event pickup name for size '%s'. Either specify pickup_name directly or ensure an active event is running.", size)
		return nil
	end
	
	local pickup_system = Managers.state.extension:system("pickup_system")
	if not pickup_system then
		mod:error("PickupSystem not available")
		return nil
	end
	
	return pickup_system:spawn_pickup(pickup_name, position, rotation)
end

function EventPickupUtils.get_active_event_info()
	local live_event_manager = Managers.live_event
	if not live_event_manager then
		return nil
	end
	
	local event_id = live_event_manager:active_event_id()
	if not event_id then
		return nil
	end
	
	local active_event = live_event_manager._events and live_event_manager._events[event_id]
	if not active_event then
		return nil
	end
	
	return {
		event_id = event_id,
		template_name = active_event.template_name,
		name = live_event_manager:get_active_event_name(),
	}
end

function EventPickupUtils.register_event_material_collected(size, player_unit, optional_material_value)
	size = size or "small"
	
	local material_value = optional_material_value or EVENT_PICKUP_VALUES[size]
	if not material_value then
		mod:error("Invalid event pickup size: %s. Use 'small', 'medium', or 'large'", size)
		return false
	end
	
	if not Managers.state.game_session:is_server() then
		mod:warning("register_event_material_collected must be called on server")
		return false
	end
	
	local caused_by_player = Managers.state.player_unit_spawn:owner(player_unit)
	if not caused_by_player then
		mod:error("Could not find player for unit")
		return false
	end
	
	if not caused_by_player.is_server then
		mod:warning("Player is not server, event may not process correctly")
	end
	
	local material_size_lookup = NetworkLookup.material_size_lookup[size]
	if not material_size_lookup then
		mod:error("Invalid material size lookup: %s", size)
		return false
	end
	
	Managers.event:trigger("mutator_pickup_collected", caused_by_player, material_size_lookup, material_value)
	
	return true
end

function EventPickupUtils.generate_event_materials(player_unit, size, count)
	size = size or "small"
	count = count or 1
	
	if not Managers.state.game_session:is_server() then
		mod:warning("generate_event_materials must be called on server")
		return false
	end
	
	for i = 1, count do
		EventPickupUtils.register_event_material_collected(size, player_unit)
	end
	
	return true
end

mod.event_pickup_utils = EventPickupUtils

local function apply_settings()
	if mod.anim_offset then
		mod.anim_offset[1] = mod:get("anim_container_x_offset")
		mod.anim_offset[2] = mod:get("anim_container_y_offset")
	else
		mod.anim_offset = {
			mod:get("anim_container_x_offset"),
			mod:get("anim_container_y_offset"),
			10
		}
	end

	local transparency = mod:get("anim_transparency")

	if mod:get("label_size") == "label_size_default" then
		mod.label_size = 26
		mod.label_y_offset = -11
	elseif mod:get("label_size") == "label_size_large" then
		mod.label_size = 32
		mod.label_y_offset = -8
	elseif mod:get("label_size") == "label_size_largest" then
		mod.label_size = 36
		mod.label_y_offset = -6
	elseif mod:get("label_size") == "label_size_small" then
		mod.label_size = 22
		mod.label_y_offset = -12
	end

	local plasteel_color_name = mod:get("plasteel_color") or "ui_hud_green_light"
	local diamantine_color_name = mod:get("diamantine_color") or "ui_toughness_default"
	local event_color_name = mod:get("event_material_color") or "terminal_text_header"

	mod.plasteel_color = Color[plasteel_color_name](transparency, true)
	mod.diamantine_color = Color[diamantine_color_name](transparency, true)
	mod.event_material_color = Color[event_color_name](transparency, true)
	mod.anim_color = mod.event_material_color

	if mod.apply_widget_settings then
		mod.apply_widget_settings()
	end
end

apply_settings()

mod:register_hud_element({
	filename = "loot_dopamine/scripts/mods/loot_dopamine/HudElementLootDopamine",
	class_name = "HudElementLootDopamine",
	visibility_groups = {
		"tactical_overlay",
		"alive",
		"communication_wheel",
	},
	use_hud_scale = true,
	validation_function = function(params)
		return Managers.state.game_mode:game_mode_name() ~= "hub"
	end
})

mod.on_setting_changed = function()
	apply_settings()
end

function mod.on_game_state_changed(status, state_name)
	if state_name == 'GameplayStateRun' or state_name == "StateGameplay" and status == "enter" then
		apply_settings()
	end
end

mod:hook(CLASS.PickupSystem, "_show_collected_materials_notification",
function(func, self, peer_id, material_type, material_size)
	if material_type == "plasteel" or material_type == "diamantine" then
		local amount = Managers.backend:session_setting("craftingMaterials", material_type, material_size, "value")
		
		if mod.show_floating_text then
			mod.show_floating_text(material_type, material_size, amount)
		end
	end

	if mod:get("disable_base_notification") then
		return
	end
	
	return func(self, peer_id, material_type, material_size)
end)


mod:hook(CLASS.MutatorGameplay, "rpc_player_interacted_mutator_materials",
function(func, self, channel_id, peer_id, material_type_lookup, material_size_lookup, interaction_type_lookup, material_value)
	local material_type = NetworkLookup.material_type_lookup[material_type_lookup]
	local material_size = NetworkLookup.material_size_lookup[material_size_lookup]
	
	if material_type == "event_material" then
		if mod.show_event_material_text then
			local notification_settings = self._side_notification_settings
			mod.show_event_material_text(material_size, material_value, notification_settings)
		end
		
		if mod:get("disable_base_notification") then
			return
		end
	end
	
	return func(self, channel_id, peer_id, material_type_lookup, material_size_lookup, interaction_type_lookup, material_value)
end)

mod:hook(CLASS.MutatorGameplay, "_show_collected_materials_notification",
function(func, self, peer_id, material_type, material_size, interaction_type_lookup, material_value)
	if material_type == "event_material" and mod:get("disable_base_notification") then
		return
	end
	
	return func(self, peer_id, material_type, material_size, interaction_type_lookup, material_value)
end)

mod:hook(CLASS.LiveEventManager, "rpc_player_collected_event_materials",
function(func, self, channel_id, peer_id, material_type_lookup, material_size_lookup, interaction_type_lookup)
	local material_type = NetworkLookup.material_type_lookup[material_type_lookup]
	local material_size = NetworkLookup.material_size_lookup[material_size_lookup]
	
	if material_type == "event_material" then
		local material_value = Managers.backend:session_setting("craftingMaterials", material_type, material_size, "value")
		
		if not material_value then
			material_value = EVENT_PICKUP_VALUES[material_size] or 1
		end
		
		if mod.show_event_material_text then
			mod.show_event_material_text(material_size, material_value)
		end
		
		if mod:get("disable_base_notification") then
			return
		end
	end
	
	return func(self, channel_id, peer_id, material_type_lookup, material_size_lookup, interaction_type_lookup)
end)

mod:hook(CLASS.LiveEventManager, "_show_collected_materials_notification",
function(func, self, event_template, peer_id, material_type, material_size, interaction_type_lookup)
	if material_type == "event_material" and mod:get("disable_base_notification") then
		return
	end
	
	return func(self, event_template, peer_id, material_type, material_size, interaction_type_lookup)
end)


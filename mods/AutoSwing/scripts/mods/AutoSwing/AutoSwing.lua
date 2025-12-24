
local Action = require("scripts/utilities/action/action")
local mod = get_mod("AutoSwing")

mod._auto_swing = false
mod._auto_heavy_swing = false

mod._last_swing_time_passed = 0
mod._release_swing_key = false

mod._weapon_action_component = false
mod._weapon_template = false

mod.auto_swing_keybind_pressed = function(is_pressed)
	mod._auto_swing = is_pressed
end

local on_slot_wielded = function (weapon_extension, slot_name)
	mod._swing_delay = 0

	mod._weapon_action_component = weapon_extension._weapon_action_component
	mod._weapon_template = weapon_extension._weapons[slot_name].weapon_template
end

local _get = function(self, input_service, action_name)
	if action_name == "action_one_hold" and input_service.type == "Ingame" then
		if mod._auto_swing and not mod._release_swing_key and mod._weapon_action_component and mod._weapon_template then
			local auto_swing = false
			local current_action_name, action_settings = Action.current_action(mod._weapon_action_component, mod._weapon_template)
			local action_chain_attack = action_settings and action_settings.allowed_chain_actions and action_settings.allowed_chain_actions.start_attack

			if (action_chain_attack and #action_chain_attack == 0 and action_chain_attack.chain_time and not action_chain_attack.chain_until) then
				local player = Managers.player:local_player_safe(1)
				local weapon_system = ScriptUnit.extension(player.player_unit, "weapon_system")
				local wielded_weapon = weapon_system:_wielded_weapon(weapon_system._inventory_component, weapon_system._weapons)
				local action_handler = weapon_system._action_handler
				local time_scale = action_handler._registered_components.weapon_action.component.time_scale
				local chain_time

				if time_scale < 1 then
					local current_action = wielded_weapon.actions[current_action_name]
					local current_action_has_reversed_timescale = current_action and action_handler._action_kind_with_reversed_timescale and action_handler._action_kind_with_reversed_timescale[current_action.kind]

					if current_action_has_reversed_timescale then
						chain_time = action_chain_attack.chain_time and action_chain_attack.chain_time * time_scale
					else
						chain_time = action_chain_attack.chain_time and action_chain_attack.chain_time / time_scale
					end
				else
					chain_time = action_chain_attack.chain_time and action_chain_attack.chain_time / time_scale
				end

				if chain_time and chain_time <= mod._last_swing_time_passed then
					auto_swing = true
				end
			else
				auto_swing = true
			end

			if (auto_swing) then
				mod._release_swing_key = true
				mod._last_swing_time_passed = 0

				return true
			end
		end

		if (mod._release_swing_key) then
			mod._release_swing_key = false
		end

		mod._last_swing_time_passed = mod._last_swing_time_passed + Managers.state.game_session.fixed_time_step
	end

	return self(input_service, action_name)
end

mod:hook_safe("PlayerUnitWeaponExtension", "on_slot_wielded", on_slot_wielded)
mod:hook("InputService", "_get", _get)
mod:hook("InputService", "_get_simulate", _get)
local mod = get_mod("ScoreboardAbilityCounter")
local scoreboard = get_mod("scoreboard")

mod.record_ability_used = mod:persistent_table("record_ability_used")
mod.record_ability_name = mod:persistent_table("record_ability_name")
mod.record_ability_previous = mod:persistent_table("record_ability_previous")

local function player_from_unit(unit)
	if unit then
		for _, player in pairs(Managers.player:players()) do
			if player.player_unit == unit then
				return player
			end
		end
	end
	return nil
end

local function get_player_id(unit)
	local player = player_from_unit(unit)
	if not player then return nil end
	return player:account_id() or player:name()
end

local function ability_hook_function(self, unit, dt, t)
	local enabled = self:ability_enabled("combat_ability")
	if not enabled then return end

	local player_id = get_player_id(unit)
	if not player_id then return end

	local health_extension = ScriptUnit.has_extension(unit, "health_system")
	if not health_extension or not health_extension:is_alive() or (health_extension:current_health_percent() or 0) == 0 then
		return
	end

	local ability_components = self._ability_components or self._components
	local component = ability_components["combat_ability"]
	if not component then return end

	local current_num_charges = component.num_charges
	local ability_name = self._equipped_abilities.combat_ability and self._equipped_abilities.combat_ability.name

	local name_previous = mod.record_ability_name[player_id]
	local charges_previous = mod.record_ability_previous[player_id] or current_num_charges

	if name_previous == ability_name and charges_previous ~= current_num_charges then
		local delta = current_num_charges - charges_previous
		if delta < 0 then
			mod.record_ability_used[player_id] = mod.record_ability_used[player_id] or 0
			mod.record_ability_used[player_id] = mod.record_ability_used[player_id] - delta

			if scoreboard then
				scoreboard:update_stat("scoreboard_ability_used", player_id, 1)
			end
		end
	end

	mod.record_ability_previous[player_id] = current_num_charges
	mod.record_ability_name[player_id] = ability_name
end

mod:hook_safe(CLASS.PlayerUnitAbilityExtension, "update", ability_hook_function)
mod:hook_safe(CLASS.PlayerHuskAbilityExtension, "update", ability_hook_function)

mod.scoreboard_rows = {
	{
		name = "scoreboard_ability_used",
		text = "ability_used",
		validation = "ASC",
		iteration = "ADD",
		group = "team",
		setting = "option_ability_used",
	}
}

return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`audible_ability_recharge` encountered an error loading the Darktide Mod Framework.")

		new_mod("audible_ability_recharge", {
			mod_script       = "audible_ability_recharge/scripts/mods/audible_ability_recharge/audible_ability_recharge",
			mod_data         = "audible_ability_recharge/scripts/mods/audible_ability_recharge/audible_ability_recharge_data",
			mod_localization = "audible_ability_recharge/scripts/mods/audible_ability_recharge/audible_ability_recharge_localization",
		})
	end,
	packages = {},
}

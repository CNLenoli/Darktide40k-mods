return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`ScoreboardAbilityCounter` encountered an error loading the Darktide Mod Framework.")

		new_mod("ScoreboardAbilityCounter", {
			mod_script       = "ScoreboardAbilityCounter/scripts/mods/ScoreboardAbilityCounter/ScoreboardAbilityCounter",
			mod_data         = "ScoreboardAbilityCounter/scripts/mods/ScoreboardAbilityCounter/ScoreboardAbilityCounter_data",
			mod_localization = "ScoreboardAbilityCounter/scripts/mods/ScoreboardAbilityCounter/ScoreboardAbilityCounter_localization",
		})
	end,
	packages = {},
}

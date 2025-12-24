return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`RecoveryMeters` encountered an error loading the Darktide Mod Framework.")

		new_mod("RecoveryMeters", {
			mod_script       = "RecoveryMeters/scripts/mods/RecoveryMeters/RecoveryMeters",
			mod_data         = "RecoveryMeters/scripts/mods/RecoveryMeters/RecoveryMeters_data",
			mod_localization = "RecoveryMeters/scripts/mods/RecoveryMeters/RecoveryMeters_localization",
		})
	end,
	packages = {},
}

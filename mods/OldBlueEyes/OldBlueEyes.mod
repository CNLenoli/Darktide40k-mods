return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`OldBlueEyes` encountered an error loading the Darktide Mod Framework.")

		new_mod("OldBlueEyes", {
			mod_script       = "OldBlueEyes/scripts/mods/OldBlueEyes/OldBlueEyes",
			mod_data         = "OldBlueEyes/scripts/mods/OldBlueEyes/OldBlueEyes_data",
			mod_localization = "OldBlueEyes/scripts/mods/OldBlueEyes/OldBlueEyes_localization",
		})
	end,
	packages = {},
}

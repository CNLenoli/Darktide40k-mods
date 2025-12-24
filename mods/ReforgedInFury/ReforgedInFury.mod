return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`ReforgedInFury` encountered an error loading the Darktide Mod Framework.")

		new_mod("ReforgedInFury", {
			mod_script       = "ReforgedInFury/scripts/mods/ReforgedInFury/ReforgedInFury",
			mod_data         = "ReforgedInFury/scripts/mods/ReforgedInFury/ReforgedInFury_data",
			mod_localization = "ReforgedInFury/scripts/mods/ReforgedInFury/ReforgedInFury_localization",
		})
	end,
	packages = {},
}

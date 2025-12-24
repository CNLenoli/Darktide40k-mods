return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`NavMap` encountered an error loading the Darktide Mod Framework.")

		new_mod("NavMap", {
			mod_script       = "NavMap/scripts/mods/NavMap/NavMap",
			mod_data         = "NavMap/scripts/mods/NavMap/NavMap_data",
			mod_localization = "NavMap/scripts/mods/NavMap/NavMap_localization",
		})
	end,
	packages = {},
}

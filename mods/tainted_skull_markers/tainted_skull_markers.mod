return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`tainted_skull_markers` encountered an error loading the Darktide Mod Framework.")

		new_mod("tainted_skull_markers", {
			mod_script       = "tainted_skull_markers/scripts/mods/tainted_skull_markers/tainted_skull_markers",
			mod_data         = "tainted_skull_markers/scripts/mods/tainted_skull_markers/tainted_skull_markers_data",
			mod_localization = "tainted_skull_markers/scripts/mods/tainted_skull_markers/tainted_skull_markers_localization",
		})
	end,
	packages = {},
}

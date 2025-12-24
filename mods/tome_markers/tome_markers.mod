return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`tome_markers` encountered an error loading the Darktide Mod Framework.")

		new_mod("tome_markers", {
			mod_script       = "tome_markers/scripts/mods/tome_markers/tome_markers",
			mod_data         = "tome_markers/scripts/mods/tome_markers/tome_markers_data",
			mod_localization = "tome_markers/scripts/mods/tome_markers/tome_markers_localization",
		})
	end,
	packages = {},
}

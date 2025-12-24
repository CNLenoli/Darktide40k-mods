return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`TaintedDevices_markers` encountered an error loading the Darktide Mod Framework.")

		new_mod("TaintedDevices_markers", {
			mod_script       = "TaintedDevices_markers/scripts/mods/TaintedDevices_markers/TaintedDevices_markers",
			mod_data         = "TaintedDevices_markers/scripts/mods/TaintedDevices_markers/TaintedDevices_markers_data",
			mod_localization = "TaintedDevices_markers/scripts/mods/TaintedDevices_markers/TaintedDevices_markers_localization",
		})
	end,
	packages = {},
}

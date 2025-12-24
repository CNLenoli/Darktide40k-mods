return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`audible_thrust` encountered an error loading the Darktide Mod Framework.")

		new_mod("audible_thrust", {
			mod_script       = "audible_thrust/scripts/mods/audible_thrust/audible_thrust",
			mod_data         = "audible_thrust/scripts/mods/audible_thrust/audible_thrust_data",
			mod_localization = "audible_thrust/scripts/mods/audible_thrust/audible_thrust_localization",
		})
	end,
	packages = {},
}

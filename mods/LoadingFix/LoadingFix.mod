return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`LoadingFix` encountered an error loading the Darktide Mod Framework.")

		new_mod("LoadingFix", {
			mod_script       = "LoadingFix/scripts/mods/LoadingFix/LoadingFix",
			mod_data         = "LoadingFix/scripts/mods/LoadingFix/LoadingFix_data",
			mod_localization = "LoadingFix/scripts/mods/LoadingFix/LoadingFix_localization",
		})
	end,
	packages = {},
}

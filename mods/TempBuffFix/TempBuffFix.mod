return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`TempBuffFix` encountered an error loading the Darktide Mod Framework.")

		new_mod("TempBuffFix", {
			mod_script       = "TempBuffFix/scripts/mods/TempBuffFix/TempBuffFix",
			mod_data         = "TempBuffFix/scripts/mods/TempBuffFix/TempBuffFix_data",
			mod_localization = "TempBuffFix/scripts/mods/TempBuffFix/TempBuffFix_localization",
		})
	end,
	packages = {},
}

return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`NoneHUD` encountered an error loading the Darktide Mod Framework.")

		new_mod("NoneHUD", {
			mod_script       = "NoneHUD/scripts/mods/NoneHUD/NoneHUD",
			mod_data         = "NoneHUD/scripts/mods/NoneHUD/NoneHUD_data",
			mod_localization = "NoneHUD/scripts/mods/NoneHUD/NoneHUD_localization",
		})
	end,
	packages = {},
}

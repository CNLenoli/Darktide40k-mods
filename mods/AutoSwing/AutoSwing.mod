return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`AutoSwing` encountered an error loading the Darktide Mod Framework.")

		new_mod("AutoSwing", {
			mod_script       = "AutoSwing/scripts/mods/AutoSwing/AutoSwing",
			mod_data         = "AutoSwing/scripts/mods/AutoSwing/AutoSwing_data",
			mod_localization = "AutoSwing/scripts/mods/AutoSwing/AutoSwing_localization",
		})
	end,
	packages = {},
}

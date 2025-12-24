return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`for_the_drip_extra` encountered an error loading the Darktide Mod Framework.")

		new_mod("for_the_drip_extra", {
			mod_script       = "for_the_drip_extra/scripts/mods/for_the_drip_extra/for_the_drip_extra",
			mod_data         = "for_the_drip_extra/scripts/mods/for_the_drip_extra/for_the_drip_extra_data",
			mod_localization = "for_the_drip_extra/scripts/mods/for_the_drip_extra/for_the_drip_extra_localization",
		})
	end,
	packages = {},
}

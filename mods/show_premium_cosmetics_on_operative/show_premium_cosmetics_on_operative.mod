return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`show_premium_cosmetics_on_operative` encountered an error loading the Darktide Mod Framework.")

		new_mod("show_premium_cosmetics_on_operative", {
			mod_script       = "show_premium_cosmetics_on_operative/scripts/mods/show_premium_cosmetics_on_operative/show_premium_cosmetics_on_operative",
			mod_data         = "show_premium_cosmetics_on_operative/scripts/mods/show_premium_cosmetics_on_operative/show_premium_cosmetics_on_operative_data",
			mod_localization = "show_premium_cosmetics_on_operative/scripts/mods/show_premium_cosmetics_on_operative/show_premium_cosmetics_on_operative_localization",
		})
	end,
	packages = {},
}

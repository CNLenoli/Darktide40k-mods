return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`view_premium_character_cosmetics` encountered an error loading the Darktide Mod Framework.")

		new_mod("view_premium_character_cosmetics", {
			mod_script       = "view_premium_character_cosmetics/scripts/mods/view_premium_character_cosmetics/view_premium_character_cosmetics",
			mod_data         = "view_premium_character_cosmetics/scripts/mods/view_premium_character_cosmetics/view_premium_character_cosmetics_data",
			mod_localization = "view_premium_character_cosmetics/scripts/mods/view_premium_character_cosmetics/view_premium_character_cosmetics_localization",
		})
	end,
	packages = {},
}

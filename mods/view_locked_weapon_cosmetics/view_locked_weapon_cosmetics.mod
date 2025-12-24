return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`view_locked_weapon_cosmetics` encountered an error loading the Darktide Mod Framework.")

		new_mod("view_locked_weapon_cosmetics", {
			mod_script       = "view_locked_weapon_cosmetics/scripts/mods/view_locked_weapon_cosmetics/view_locked_weapon_cosmetics",
			mod_data         = "view_locked_weapon_cosmetics/scripts/mods/view_locked_weapon_cosmetics/view_locked_weapon_cosmetics_data",
			mod_localization = "view_locked_weapon_cosmetics/scripts/mods/view_locked_weapon_cosmetics/view_locked_weapon_cosmetics_localization",
		})
	end,
	packages = {},
}

return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`Aura` encountered an error loading the Darktide Mod Framework.")

		new_mod("Aura", {
			mod_script       = "Aura/scripts/mods/Aura/Aura",
			mod_data         = "Aura/scripts/mods/Aura/Aura_data",
			mod_localization = "Aura/scripts/mods/Aura/Aura_localization",
		})
	end,
	packages = {},
}

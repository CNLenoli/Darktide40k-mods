return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`Customization_NPC_clothes` encountered an error loading the Darktide Mod Framework.")

		new_mod("Customization_NPC_clothes", {
			mod_script       = "Customization_NPC_clothes/scripts/mods/Customization_NPC_clothes/Customization_NPC_clothes",
			mod_data         = "Customization_NPC_clothes/scripts/mods/Customization_NPC_clothes/Customization_NPC_clothes_data",
			mod_localization = "Customization_NPC_clothes/scripts/mods/Customization_NPC_clothes/Customization_NPC_clothes_localization",
		})
	end,
	packages = {},
}

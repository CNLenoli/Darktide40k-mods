return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`UltraStubber` encountered an error loading the Darktide Mod Framework.")

		new_mod("UltraStubber", {
			mod_script       = "UltraStubber/scripts/mods/UltraStubber/UltraStubber",
			mod_data         = "UltraStubber/scripts/mods/UltraStubber/UltraStubber_data",
			mod_localization = "UltraStubber/scripts/mods/UltraStubber/UltraStubber_localization",
		})
	end,
	packages = {},
}

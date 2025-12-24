return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`CaptainShield` encountered an error loading the Darktide Mod Framework.")

		new_mod("CaptainShield", {
			mod_script       = "CaptainShield/scripts/mods/CaptainShield/CaptainShield",
			mod_data         = "CaptainShield/scripts/mods/CaptainShield/CaptainShield_data",
			mod_localization = "CaptainShield/scripts/mods/CaptainShield/CaptainShield_localization",
		})
	end,
	packages = {},
}

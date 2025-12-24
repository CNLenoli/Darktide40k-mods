return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`ShenheFriendly` encountered an error loading the Darktide Mod Framework.")

		new_mod("ShenheFriendly", {
			mod_script       = "ShenheFriendly/scripts/mods/ShenheFriendly/ShenheFriendly",
			mod_data         = "ShenheFriendly/scripts/mods/ShenheFriendly/ShenheFriendly_data",
			mod_localization = "ShenheFriendly/scripts/mods/ShenheFriendly/ShenheFriendly_localization",
		})
	end,
	packages = {},
}

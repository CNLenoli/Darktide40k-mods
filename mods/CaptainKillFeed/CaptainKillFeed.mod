return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`CaptainKillFeed` encountered an error loading the Darktide Mod Framework.")

		new_mod("CaptainKillFeed", {
			mod_script       = "CaptainKillFeed/scripts/mods/CaptainKillFeed/CaptainKillFeed",
			mod_data         = "CaptainKillFeed/scripts/mods/CaptainKillFeed/CaptainKillFeed_data",
			mod_localization = "CaptainKillFeed/scripts/mods/CaptainKillFeed/CaptainKillFeed_localization",
		})
	end,
	packages = {},
}

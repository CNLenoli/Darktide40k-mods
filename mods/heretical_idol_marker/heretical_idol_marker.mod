return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`heretical_idol_marker` encountered an error loading the Darktide Mod Framework.")

		new_mod("heretical_idol_marker", {
			mod_script       = "heretical_idol_marker/scripts/mods/heretical_idol_marker/heretical_idol_marker",
			mod_data         = "heretical_idol_marker/scripts/mods/heretical_idol_marker/heretical_idol_marker_data",
			mod_localization = "heretical_idol_marker/scripts/mods/heretical_idol_marker/heretical_idol_marker_localization",
		})
	end,
	packages = {},
}

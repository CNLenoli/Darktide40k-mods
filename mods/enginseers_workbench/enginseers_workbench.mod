return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`Enginseer's Workbench` encountered an error loading the Darktide Mod Framework.")

		new_mod("enginseers_workbench", {
			mod_script       = "enginseers_workbench/scripts/mods/enginseers_workbench/enginseers_workbench",
			mod_data         = "enginseers_workbench/scripts/mods/enginseers_workbench/enginseers_workbench_data",
			mod_localization = "enginseers_workbench/scripts/mods/enginseers_workbench/enginseers_workbench_localization",
		})
	end,
	packages = {},
}
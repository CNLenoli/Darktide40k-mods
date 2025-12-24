-- File: MoarDots.mod
return {
    run = function()
        fassert(rawget(_G, "new_mod"), "`MoarDots` couldn't find the Darktide Mod Framework (DMF).")

        new_mod("MoarDots", {
            mod_script       = "MoarDots/scripts/mods/MoarDots/MoarDots",
            mod_data         = "MoarDots/scripts/mods/MoarDots/MoarDots_data",
            mod_localization = "MoarDots/scripts/mods/MoarDots/MoarDots_localization",
        })
    end,
    packages = {},
}

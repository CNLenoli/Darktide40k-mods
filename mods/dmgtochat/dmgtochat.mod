return {
  run = function()
    -- make sure DMF is loaded first
    fassert(rawget(_G, "new_mod"), "`dmgtochat` encountered an error loading the Darktide Mod Framework.")

    -- register mod
    new_mod("dmgtochat", {
      mod_script       = "dmgtochat/scripts/mods/dmgtochat/dmgtochat",
      mod_data         = "dmgtochat/scripts/mods/dmgtochat/dmgtochat_data",
      mod_localization = "dmgtochat/scripts/mods/dmgtochat/dmgtochat_localization",
    })
  end,
  packages = {},
}

-- dmgtochat_data.lua
local mod = get_mod("dmgtochat")

return {
  name         = mod:localize("mod_name"),
  description  = mod:localize("mod_description"),
  is_togglable = true,
  options      = {
    widgets = {
      {
        setting_id    = "mod_operative",
        type          = "checkbox",
        default_value = true,
        text          = "mod_operative",
        tooltip       = "mod_operative_desc",
      },
      {
        setting_id    = "make_verbose",
        type          = "checkbox",
        default_value = false,
        text          = "make_verbose",
        tooltip       = "make_verbose_desc",
      },
      {
        setting_id    = "colored_output",
        type          = "checkbox",
        default_value = false,
        text          = "colored_output",
        tooltip       = "colored_output_desc",
      },
      {
        setting_id = "mod_limiter",
        type       = "group",
        text       = "mod_limiter",
        sub_widgets = {
          {
            setting_id    = "echo_vox",
            type          = "checkbox",
            default_value = false,
            text          = "echo_vox",
            tooltip       = "echo_vox_desc",
          },
        }
      },
    }
  }
}

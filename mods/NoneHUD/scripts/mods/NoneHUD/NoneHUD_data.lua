-- @Author: 我是派蒙啊
-- @Date:   2024-11-04 09:40:49
-- @Last Modified by:   我是派蒙啊
-- @Last Modified time: 2024-11-04 10:45:19
local mod = get_mod("NoneHUD")

return {
  name = mod:localize("mod_name"),
  description = mod:localize("mod_description"),
  is_togglable = true,
  options = {
    widgets = {
      {
        setting_id = "hide_hud",
        type = "checkbox",
        default_value = true,
      },
      {
        setting_id = "toggle_hud",
        type = "keybind",
        default_value = {},
        keybind_trigger = "pressed",
        keybind_type = "function_call",
        function_name = "toggle_hud",
      },
    }
  }
}

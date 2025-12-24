local mod = get_mod("barrels")

return {
  name = mod:localize("mod_name"),
  description = mod:localize("mod_description"),
  is_togglable = true,
  options = { widgets = {} }
}

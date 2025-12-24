local mod = get_mod("RecoveryMeters")

local color_option = {}
local alignments = {}

for i, name in ipairs({"left", "center", "right"}) do
	alignments[i] = {
		text = name,
		value = name,
	}
end

local _is_duplicated = function(a)
    local join = function(t)
        return string.format("%s,%s,%s", t[2], t[3], t[4])
    end

    for i, table in ipairs(color_option) do
        local b = Color[table.text](255, true)

        if join(a) == join(b) then
            return true
        end
    end

    return false
end

for i, name in ipairs(Color.list) do
    if not _is_duplicated(Color[name](255, true)) then
        color_option[#color_option + 1] = { text = name, value = name }
    end
end

table.sort(color_option, function(a, b)
    return a.text < b.text
end)

return {
	name = "Recovery Meters",
	description = mod:localize("mod_description"),
	is_togglable = true,
	allow_rehooking = true,
	options = {
		widgets = {
			{
				setting_id = "stam_group",
				type = "group",
				sub_widgets = {
					{
						setting_id = "stamina",
						type = "checkbox",
						default_value = true,
					},
					{
						setting_id = "stamina_width",
						type = "numeric",
						default_value = 212,
						range = { 5, 300 },
						decimals_number = 0,
					},
					{
						setting_id = "stamina_height",
						type = "numeric",
						default_value = 4,
						range = { 1, 30 },
						decimals_number = 0,
					},
					{
						setting_id = "stamina_offset_x",
						type = "numeric",
						default_value = 0,
						range = { -100, 100 },
						decimals_number = 0,
					},
					{
						setting_id = "stamina_offset_y",
						type = "numeric",
						default_value = 4,
						range = { -100, 100 },
						decimals_number = 0,
					},
					{
						setting_id = "stamina_align",
						type = "dropdown",
						default_value = "left",
						options = table.clone(alignments),
					},
					{
						setting_id = "stamina_full_color",
						type = "dropdown",
						default_value = "ui_red_light",
						options = table.clone(color_option)
					},
					{
						setting_id = "stamina_empty_color",
						type = "dropdown",
						default_value = "ui_green_light",
						options = table.clone(color_option)
					},
				},
			},
			{
				setting_id = "dodge_group",
				type = "group",
				sub_widgets = {
					{
						setting_id = "dodge",
						type = "checkbox",
						default_value = true,
					},
					{
						setting_id = "dodge_width",
						type = "numeric",
						default_value = 212,
						range = { 5, 300 },
						decimals_number = 0,
					},
					{
						setting_id = "dodge_height",
						type = "numeric",
						default_value = 4,
						range = { 1, 30 },
						decimals_number = 0,
					},
					{
						setting_id = "dodge_offset_x",
						type = "numeric",
						default_value = 0,
						range = { -100, 100 },
						decimals_number = 0,
					},
					{
						setting_id = "dodge_offset_y",
						type = "numeric",
						default_value = 3,
						range = { -100, 100 },
						decimals_number = 0,
					},
					{
						setting_id = "dodge_align",
						type = "dropdown",
						default_value = "left",
						options = table.clone(alignments),
					},
					{
						setting_id = "dodge_full_color",
						type = "dropdown",
						default_value = "ui_red_light",
						options = table.clone(color_option)
					},
					{
						setting_id = "dodge_empty_color",
						type = "dropdown",
						default_value = "ui_green_light",
						options = table.clone(color_option)
					},
					{
						setting_id = "dodge_show_cooldown",
						type = "checkbox",
						default_value = true,
					},
				},
			},
			{
				setting_id = "reverse",
				type = "checkbox",
				default_value = false,
			},
		}
	}
}

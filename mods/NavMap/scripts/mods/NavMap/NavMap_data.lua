local mod = get_mod("NavMap")

return {
	name = "迷你地图",
	description = mod:localize("mod_description"),
	is_togglable = true,
	options = {
		widgets = {
			{
				setting_id = "map",
				type = "keybind",
				keybind_trigger = "pressed",
				keybind_type = "function_call",
				function_name = "mapToggle",
				default_value = {"m"},
			},
			{
				setting_id = "zoomIn",
				type = "keybind",
				keybind_trigger = "pressed",
				keybind_type = "function_call",
				function_name = "zoomIn",
				default_value = {"oem_comma"},
			},
			{
				setting_id = "zoomOut",
				type = "keybind",
				keybind_trigger = "pressed",
				keybind_type = "function_call",
				function_name = "zoomOut",
				default_value = {'oem_period'},
			},
			{
				setting_id = "defaultZoom",
				type = "numeric",
				default_value = 5,
				range = {1, 10},
			},
			{
				setting_id = "mmSize",
				type = "numeric",
				default_value = 300,
				range = {100, 1000},
			},
			{
				setting_id = "mDotSize",
				type = "numeric",
				default_value = 1,
				range = {1, 5},
				decimals_number = 1,
			},
			{
				setting_id = "uDotSize",
				type = "numeric",
				default_value = 5,
				range = {1, 10},
				decimals_number = 1,
			},
			{
				setting_id = "MMOffset",
				type = "group",
				sub_widgets = {
					{
						setting_id = "MMX",
						type = "numeric",
						default_value = 0,
						range = {0, 2000},
					},
					{
						setting_id = "MMY",
						type = "numeric",
						default_value = 0,
						range = {0, 2000},
					},
				},
			},
			{
				setting_id = "BColor",
				type = "group",
				sub_widgets = {
					{
						setting_id = "BA",
						type = "numeric",
						default_value = 0,
						range = {0, 1},
						decimals_number = 2,
					},
					{
						setting_id = "BR",
						type = "numeric",
						default_value = 1,
						range = {0, 1},
						decimals_number = 2,
					},
					{
						setting_id = "BG",
						type = "numeric",
						default_value = 1,
						range = {0, 1},
						decimals_number = 2,
					},
					{
						setting_id = "BB",
						type = "numeric",
						default_value = 1,
						range = {0, 1},
						decimals_number = 2,
					},
				},
			},
			{
				setting_id = "BGColor",
				type = "group",
				sub_widgets = {
					{
						setting_id = "BGA",
						type = "numeric",
						default_value = 0,
						range = {0, 1},
						decimals_number = 2,
					},
					{
						setting_id = "BGR",
						type = "numeric",
						default_value = 0,
						range = {0, 1},
						decimals_number = 2,
					},
					{
						setting_id = "BGG",
						type = "numeric",
						default_value = 0,
						range = {0, 1},
						decimals_number = 2,
					},
					{
						setting_id = "BGB",
						type = "numeric",
						default_value = 0,
						range = {0, 1},
						decimals_number = 2,
					},
				},
			},
			{
				setting_id = "mapColor",
				type = "group",
				sub_widgets = {
					{
						setting_id = "mapA",
						type = "numeric",
						default_value = 1,
						range = {0, 1},
						decimals_number = 2,
					},
					{
						setting_id = "mapR",
						type = "numeric",
						default_value = 1,
						range = {0, 1},
						decimals_number = 2,
					},
					{
						setting_id = "mapG",
						type = "numeric",
						default_value = 1,
						range = {0, 1},
						decimals_number = 2,
					},
					{
						setting_id = "mapB",
						type = "numeric",
						default_value = 1,
						range = {0, 1},
						decimals_number = 2,
					},
				},
			},
			{
				setting_id = "unitColor",
				type = "group",
				sub_widgets = {
					{
						setting_id = "unitA",
						type = "numeric",
						default_value = 1,
						range = {0, 1},
						decimals_number = 2,
					},
					{
						setting_id = "unitR",
						type = "numeric",
						default_value = 0,
						range = {0, 1},
						decimals_number = 2,
					},
					{
						setting_id = "unitG",
						type = "numeric",
						default_value = 1,
						range = {0, 1},
						decimals_number = 2,
					},
					{
						setting_id = "unitB",
						type = "numeric",
						default_value = 0,
						range = {0, 1},
						decimals_number = 2,
					},
				},
			},
		}
	}
}

local InputUtils = require("scripts/managers/input/input_utils")

local localization = {
	mod_title = {
		en = "Loot Dopamine",
		["zh-cn"] = "战利品+1",
	},
	mod_description = {
		en = "Shows floating combat text when teammates pick up Plasteel or Diamantine. Option to disable base game notifications.",
		["zh-cn"] = "队友拾取塑钢或钻石时显示浮动战斗文字。可选禁用基础游戏通知。",
	},
	disable_base_notification = {
		en = "Disable Base Game Notification",
		["zh-cn"] = "禁用基础游戏通知",
	},
	disable_base_notification_description = {
		en = "Disables the base game's material pickup notification on the right side of the screen.",
		["zh-cn"] = "禁用屏幕右侧基础游戏的材料拾取通知。",
	},
	show_totals = {
		en = "Show Totals Display",
		["zh-cn"] = "显示总量统计",
	},
	show_totals_description = {
		en = "Shows the total plasteel and diamantine collected at the top of the screen when materials are picked up.",
		["zh-cn"] = "拾取材料时在屏幕顶部显示已收集的塑钢和钻石总量。",
	},
	floating_text_options = {
		en = "Floating Text Options",
		["zh-cn"] = "浮动文字选项",
	},
	anim_container_x_offset = {
		en = "X Offset",
		["zh-cn"] = "X轴偏移",
	},
	anim_container_x_offset_description = {
		en = "Horizontal offset of the floating text.",
		["zh-cn"] = "浮动文字的水平偏移。",
	},
	anim_container_y_offset = {
		en = "Y Offset",
		["zh-cn"] = "Y轴偏移",
	},
	anim_container_y_offset_description = {
		en = "Vertical offset of the floating text.",
		["zh-cn"] = "浮动文字的垂直偏移。",
	},
	anim_transparency = {
		en = "Transparency",
		["zh-cn"] = "透明度",
	},
	anim_transparency_description = {
		en = "Transparency of the floating text (0-255).",
		["zh-cn"] = "浮动文字的透明度（0-255）。",
	},
	anim_color = {
		en = "Colour",
		["zh-cn"] = "颜色",
	},
	anim_color_description = {
		en = "Color of the floating text (overridden by material-specific colors).",
		["zh-cn"] = "浮动文字的颜色（会被特定材料颜色覆盖）。",
	},
	label_size = {
		en = "Text Size",
		["zh-cn"] = "文本大小",
	},
	label_size_description = {
		en = "Size of the floating text.",
		["zh-cn"] = "浮动文字的大小。",
	},
	default = {
		en = "Default",
		["zh-cn"] = "默认",
	},
	large = {
		en = "Large",
		["zh-cn"] = "大",
	},
	largest = {
		en = "Largest",
		["zh-cn"] = "最大",
	},
	small = {
		en = "Small",
		["zh-cn"] = "小",
	},
	color_options = {
		en = "Color Options",
		["zh-cn"] = "颜色选项",
	},
	plasteel_color = {
		en = "Plasteel Color",
		["zh-cn"] = "塑钢颜色",
	},
	plasteel_color_description = {
		en = "Color of the floating text when plasteel is picked up.",
		["zh-cn"] = "拾取塑钢时浮动文字的颜色。",
	},
	diamantine_color = {
		en = "Diamantine Color",
		["zh-cn"] = "钻石钢颜色",
	},
	diamantine_color_description = {
		en = "Color of the floating text when diamantine is picked up.",
		["zh-cn"] = "拾取钻石时浮动文字的颜色。",
	},
	event_material_color = {
		en = "Event Material Color",
		["zh-cn"] = "活动材料颜色",
	},
	event_material_color_description = {
		en = "Color of the floating text when event materials are picked up.",
		["zh-cn"] = "拾取活动材料时浮动文字的颜色。",
	},
}

local function readable(text)
	local readable_string = ""
	for token in string.gmatch(text, "([^_]+)") do
		local first = string.sub(token, 1, 1)
		token = string.format("%s%s", string.upper(first), string.sub(token, 2))
		readable_string = string.trim(string.format("%s %s", readable_string, token))
	end
	return readable_string
end

for _, color_name in ipairs(Color.list) do
	local color_values = Color[color_name](100, true)
	local text = InputUtils.apply_color_to_input_text(readable(color_name), color_values)
	localization[color_name] = {
		en = text,
	}
end

return localization
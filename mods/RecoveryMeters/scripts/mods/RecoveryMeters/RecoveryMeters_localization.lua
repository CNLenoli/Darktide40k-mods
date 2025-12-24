local loc = {
	mod_description = {
		en = "Show recovery meters for stamina and dodges",
		["zh-cn"] = "显示耐力与闪避的恢复进度条",
	},
	stam_group = {
		en = "Stamina",
		["zh-cn"] = "耐力",
	},
	stamina = {
		en = "Enabled",
		["zh-cn"] = "启用",
	},
	stamina_width = {
		en = "Width",
		["zh-cn"] = "宽度",
	},
	stamina_height = {
		en = "Height",
		["zh-cn"] = "高度",
	},
	stamina_offset_x = {
		en = "X Offset",
		["zh-cn"] = "X轴偏移",
	},
	stamina_offset_y = {
		en = "Y Offset",
		["zh-cn"] = "Y轴偏移",
	},
	stamina_align = {
		en = "Alignment",
		["zh-cn"] = "对齐方式",
	},
	stamina_full_color = {
		en = "Full Color",
		["zh-cn"] = "充盈颜色",
	},
	stamina_empty_color = {
		en = "Empty Color",
		["zh-cn"] = "空槽颜色",
	},
	dodge_group = {
		en = "Dodge",
		["zh-cn"] = "闪避",
	},
	dodge = {
		en = "Enabled",
		["zh-cn"] = "启用",
	},
	dodge_width = {
		en = "Width",
		["zh-cn"] = "宽度",
	},
	dodge_height = {
		en = "Height",
		["zh-cn"] = "高度",
	},
	dodge_offset_x = {
		en = "X Offset",
		["zh-cn"] = "X轴偏移",
	},
	dodge_offset_y = {
		en = "Y Offset",
		["zh-cn"] = "Y轴偏移",
	},
	dodge_align = {
		en = "Alignment",
		["zh-cn"] = "对齐方式",
	},
	dodge_full_color = {
		en = "Full Color",
		["zh-cn"] = "充盈颜色",
	},
	dodge_empty_color = {
		en = "Empty Color",
		["zh-cn"] = "空槽颜色",
	},
	dodge_show_cooldown = {
		en = "Show before internal cooldown starts",
		["zh-cn"] = "在内置冷却开始前显示",
	},
	left = {
		en = "Left",
		["zh-cn"] = "左",
	},
	center = {
		en = "Center",
		["zh-cn"] = "居中",
	},
	right = {
		en = "Right",
		["zh-cn"] = "右",
	},
	reverse = {
		en = "Reverse (Empty to Filled)",
		["zh-cn"] = "反向（从空到满）",
	},
}

for i, name in ipairs(Color.list) do
    local c = Color[name](255, true)
    local text = string.format("{#color(%s,%s,%s)}%s{#reset()}", c[2], c[3], c[4], string.gsub(name, "_", " "))

    loc[name] = {}
    loc[name].en = text
    -- 为颜色名称添加中文翻译，保持原有的格式和颜色代码
    loc[name]["zh-cn"] = text -- 保持英文颜色名称显示，但添加中文键位
end

return loc
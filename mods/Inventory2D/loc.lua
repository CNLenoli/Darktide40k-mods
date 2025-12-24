local loc = {
	mod_name = {
		en = "库存视图优化"
	},
	mod_description = {
		en = "它使你查看库存更加方便."
	},
	group_main_toggles = {
		en = "查看切换"
	},
	group_grid_layout = {
		en = "网格布局"
	},
	group_item_details = {
		en = "项目详情"
	},
	group_text = {
		en = "文本"
	},
	enable_for_primary_weapons = {
		en = "主要（近战）武器"
	},
	enable_for_primary_weapons_description = {
		en = "在查看主要（近战）武器时启用2D库存网格"
	},
	enable_for_secondary_weapons = {
		en = "次要（远程）武器"
	},
	enable_for_secondary_weapons_description = {
		en = "在查看次级（远程）武器时，启用2D库存网格."
	},
	enable_for_curios = {
		en = "古玩"
	},
	enable_for_curios_description = {
		en = "在查看古玩时启用2D库存网格."
	},
	show_rarity_tag = {
		en = "显示稀有性标签"
	},
	show_rarity_tag_description = {
		en = "揭示每件物品最左边未修改时的稀有性彩色竖条。."
	},
	darken_item_icons = {
		en = "使物品图标变暗 (%%)"
	},
	darken_item_icons_description = {
		en = "使项目的图标/预览变暗。如果需要的话，这个选项主要是为了在图标和文本之间提供更多的对比。."
	},
	show_curio_blessing_text = {
		en = "显示古玩的祝福文字"
	},
	show_curio_blessing_text_description = {
		en = "在你看到武器祝福图标的地方显示描述古玩祝福的文字，如果它是一把武器的话。如果启用了 \"古玩细节模式\" 这个设置就不会起作用."
	},
	curio_detail_mode = {
		en = "古玩细节模式"
	},
	curio_detail_mode_description = {
		en = "从库存网格项目中移除古玩的名称和等级，并以描述古玩属性的文字取代。."
	},
	show_item_base_level = {
		en = "显示项目基础评级"
	},
	show_item_base_level_description = {
		en = "在总级别旁边显示项目的基本评级."
	},
	show_equipped_glow = {
		en = "显示装备的光辉"
	},
	show_equipped_glow_description = {
		en = "当你装备的物品出现在库存列表中时，可以在其周围显示白色的光晕。之所以增加这个功能，是因为在使用2D网格布局时，显然更难识别正常的装备图标。."
	},
	items_per_row = {
		en = "每行项目"
	},
	items_per_row_description = {
		en = "在每个水平行中显示的库存物品的数量。要把它设置为1，请删了mod 括弧笑"
	},
	grid_spacing = {
		en = "网格间距"
	},
	grid_spacing_description = {
		en = "库存物品之间保持的空间数量."
	},
	show_traits = {
		en = "显示特质",
	},
	show_traits_description = {
		en = "在项目的左下角切换显示特性图标."
	},
	item_name_font_size = {
		en = "项目名称 字体大小"
	},
	item_name_font_size_description = {
		en = "设置项目显示名称的字体大小，通常显示在每个项目的左上角."
	},
	item_level_font_size = {
		en = "项目级别字体大小"
	},
	item_level_font_size_description = {
		en = "设置通常显示在每个项目右下角的总项目级别编号的字体大小。."
	},
	item_base_level_font_size = {
		en = "项目基本水平字体大小",
	},
	item_base_level_font_size_description = {
		en = "项目基本级别编号的字体大小，可以用 \"显示项目基础水平\" 设置."
	},
	curio_blessing_font_size = {
		en = "古玩祝福的字体大小"
	},
	curio_blessing_font_size_description = {
		en = "设置显示在物品左下角的古玩祝福文字的字体大小。."
	},
	curio_detail_mode_perks_font_size = {
		en = "古玩细节模式： 字体大小"
	},
	curio_detail_mode_perks_font_size_description = {
		en = "设置中福利文本的字体大小 \"古玩细节模式\"."
	},
	curio_detail_mode_blessing_font_size = {
		en = "古玩细节模式：祝福字体大小"
	},
	curio_detail_mode_blessing_font_size_description = {
		en = "设置中祝福文字的字体大小 \"福字体大小\"."
	}
}

local abbreviations = Mods.file.dofile("Inventory2D/abbreviations")

for k, v in pairs(abbreviations) do
	loc[k] = v
end

return loc

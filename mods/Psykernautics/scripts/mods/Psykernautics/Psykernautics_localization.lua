return {
    mod_name = {
        en = "Psykernautics",
        ["zh-cn"] = "灵能先知",
    },
    mod_description = {
        en = "Visualise Psyker peril ranges with customizable circles and layered enemy outlines, including elite colors, override highlights, and optional warnings for foes just outside the blast radius.",
        ["zh-cn"] = "通过可自定义的范围和分层敌人轮廓可视化灵能者过载自爆范围，包括精英颜色、覆盖高亮以及可选的在爆炸半径外敌人的警告。",
    },
    
    -- Group headers
    group_auto_circle = {
        en = "Auto Circle Settings",
        ["zh-cn"] = "天地同寿范围设置",
    },
    group_performance = {
        en = "Performance & Limits",
        ["zh-cn"] = "性能与限制",
    },
    group_manual_circle = {
        en = "Manual Circle Settings",
        ["zh-cn"] = "自定义范围设置",
    },
    group_circle_outlines = {
        en = "Circle Outline Layers",
        ["zh-cn"] = "天地同寿覆盖范围",
    },
    group_directional_highlight = {
        en = "Directional Highlighting",
        ["zh-cn"] = "指向性高亮",
    },
    group_override_highlight = {
        en = "Override Highlight",
        ["zh-cn"] = "覆盖高亮",
    },
    group_outside_highlight = {
        en = "Outside Highlight",
        ["zh-cn"] = "外部高亮",
    },
    group_elite_highlight = {
        en = "Elite Highlight Layer",
        ["zh-cn"] = "精英高亮层",
    },
    group_highlight_filters = {
        en = "Highlight Filters",
        ["zh-cn"] = "高亮过滤器",
    },
    group_category_colors = {
        en = "Category Colours",
        ["zh-cn"] = "分类颜色",
    },
    group_layer_priorities = {
        en = "Layer Priorities",
        ["zh-cn"] = "图层优先级",
    },
    group_per_enemy_colors = {
        en = "Per-Enemy Color Overrides",
        ["zh-cn"] = "单个敌人颜色覆盖",
    },
    max_outline_entities = {
        en = "Maximum Outlined Enemies",
        ["zh-cn"] = "最大轮廓敌人数量",
    },
    max_outline_entities_description = {
        en = "Hard cap on the total number of enemies that can be outlined across all layers. Set to 0 for no cap.",
        ["zh-cn"] = "所有图层中可显示轮廓的敌人总数硬上限。设置为0表示无上限。",
    },
    outline_limit_scale = {
        en = "Outline Limit Multiplier",
        ["zh-cn"] = "轮廓限制倍率",
    },
    outline_limit_scale_description = {
        en = "Scales the maximum outlined enemies value. Use values below 1.0 to clamp harder, or above 1.0 to allow more outlines.",
        ["zh-cn"] = "缩放最大轮廓敌人数值。使用低于1.0的值来更严格限制，或高于1.0的值允许更多轮廓。",
    },
    enable_per_enemy_colors = {
        en = "Enable Per-Enemy Colors",
        ["zh-cn"] = "启用单个敌人颜色",
    },
    enable_per_enemy_colors_description = {
        en = "Global toggle for per-enemy color overrides. When disabled, per-enemy colors are ignored unless Elite Color Source is set to 'Per Enemy (Always Active)'.",
        ["zh-cn"] = "单个敌人颜色覆盖的全局开关。禁用时，除非精英颜色源设置为'单个敌人（始终激活）'，否则忽略单个敌人颜色。",
    },
    group_maintenance = {
        en = "Maintenance & Overrides",
        ["zh-cn"] = "维护与覆盖",
    },
    
    -- Auto-Detection Circle Settings
    enable_auto_circle = {
        en = "Enable Auto Circle",
        ["zh-cn"] = "启用天地同寿覆盖范围",
    },
    enable_auto_circle_description = {
        en = "Show circle that auto-detects peril explosion radius. Base: 10m, with Crystalline Will talent: 12.5m. Updates in real-time when talent is equipped/removed.",
        ["zh-cn"] = "显示灵能者过载爆炸半径的范围覆盖范围。基础：10米，装备晶化意志天赋：12.5米。装备/移除天赋时实时更新。",
    },
    auto_size_multiplier = {
        en = "Auto Circle Size Multiplier",
        ["zh-cn"] = "天地同寿大小倍率",
    },
    auto_size_multiplier_description = {
        en = "Size multiplier for the auto-detected explosion radius circle (1.0 = matches the detected radius).",
        ["zh-cn"] = "自动检测爆炸半径范围的大小倍率（1.0 = 匹配检测到的半径）。",
    },
    auto_transparency = {
        en = "Auto Circle Transparency",
        ["zh-cn"] = "天地同寿范围透明度",
    },
    auto_transparency_description = {
        en = "Transparency for auto circle (0 = invisible, 100 = fully visible)",
        ["zh-cn"] = "灵能者过载自爆范围的透明度（0 = 完全透明，100 = 完全可见）",
    },
    auto_circle_color = {
        en = "Auto Circle Color",
        ["zh-cn"] = "天地同寿范围颜色",
    },
    auto_circle_color_description = {
        en = "Color of the auto-detected explosion radius circle",
        ["zh-cn"] = "自动检测爆炸半径范围的颜色",
    },
    auto_peril_threshold = {
        en = "Auto Circle Peril Threshold",
        ["zh-cn"] = "天地同寿过载阈值",
    },
    auto_peril_threshold_description = {
        en = "Only show auto circle when peril is at or above this percentage (0 = always show). Psyker only.",
        ["zh-cn"] = "仅当过载达到或超过此百分比时显示自动范围（0 = 始终显示）。仅限灵能者。",
    },
    show_radius_debug = {
        en = "Show Radius Debug Info",
        ["zh-cn"] = "显示半径调试信息",
    },
    show_radius_debug_description = {
        en = "Show console messages with current explosion radius and talent status. Useful for verifying auto-detection is working.",
        ["zh-cn"] = "在控制台显示当前爆炸半径和天赋状态的信息。用于验证自动检测是否正常工作。",
    },
    auto_height_count = {
        en = "Auto Circle Height Projection Count",
        ["zh-cn"] = "天地同寿高度投影数量",
    },
    auto_height_count_description = {
        en = "Number of circles to project above base level when height projection is enabled (1-10). Each circle is 1 meter apart. Default: 3 circles at +1m, +2m, +3m.",
        ["zh-cn"] = "启用高度投影时在基础高度上方投影的范围数量（1~10）。每个范围相隔1米。默认：3个范围，高度+1米、+2米、+3米。",
    },
    
    -- Manual Circle Settings
    enable_manual_circle = {
        en = "Enable Manual Circle",
        ["zh-cn"] = "启用自定义范围",
    },
    enable_manual_circle_description = {
        en = "Show a custom-sized circle with manually specified radius. Useful for marking other distances or having a reference circle.",
        ["zh-cn"] = "显示具有自定义指定半径的自定义大小范围。用于标记其他距离或作为参考范围。",
    },
    manual_radius = {
        en = "Manual Circle Radius",
        ["zh-cn"] = "自定义范围半径",
    },
    manual_radius_description = {
        en = "Radius for the manual reference circle in meters. Now matches the auto circle behavior (e.g., radius 5 = ~5m radius in-game, radius 10 = ~10m radius). Base explosion radius is 10m. Default: 5m",
        ["zh-cn"] = "自定义参考范围的半径（米）。现在匹配自动范围行为（例如，半径5=游戏中约5米半径，半径10=约10米半径）。基础爆炸半径为10米。默认：5米",
    },
    manual_size_multiplier = {
        en = "Manual Circle Size Multiplier",
        ["zh-cn"] = "自定义范围大小倍率",
    },
    manual_size_multiplier_description = {
        en = "Additional size multiplier for the manual circle (1.0 = set radius, higher = larger)",
        ["zh-cn"] = "自定义范围的额外大小倍率（1.0=设置半径，更高=更大）",
    },
    manual_transparency = {
        en = "Manual Circle Transparency",
        ["zh-cn"] = "自定义范围透明度",
    },
    manual_transparency_description = {
        en = "Transparency for manual circle (0 = invisible, 100 = fully visible)",
        ["zh-cn"] = "自定义范围的透明度（0=完全透明，100=完全可见）",
    },
    manual_circle_color = {
        en = "Manual Circle Color",
        ["zh-cn"] = "自定义范围颜色",
    },
    manual_circle_color_description = {
        en = "Color of the manual circle",
        ["zh-cn"] = "自定义范围的颜色",
    },
    manual_peril_threshold = {
        en = "Manual Circle Peril Threshold",
        ["zh-cn"] = "自定义范围过载阈值",
    },
    manual_peril_threshold_description = {
        en = "Only show manual circle when peril is at or above this percentage (0 = always show). Psyker only.",
        ["zh-cn"] = "仅当过载达到或超过此百分比时显示自定义范围（0 = 始终显示）。仅限灵能者。",
    },
    manual_height_count = {
        en = "Manual Circle Height Projection Count",
        ["zh-cn"] = "自定义范围高度投影数量",
    },
    manual_height_count_description = {
        en = "Number of circles to project above base level when height projection is enabled (1-10). Each circle is 1 meter apart. Default: 3 circles at +1m, +2m, +3m.",
        ["zh-cn"] = "启用高度投影时在基础高度上方投影的范围数量（1-10）。每个范围相隔1米。默认：3个范围，高度+1米、+2米、+3米。",
    },
    height_projection = {
        en = "Height Projection",
        ["zh-cn"] = "高度投影",
    },
    height_projection_description = {
        en = "Enable vertical stacking of circles at elevated heights. Each circle system uses its own count setting. Note: Base circle (0m) and below circle (-1m) are always shown for better visibility when jumping.",
        ["zh-cn"] = "在高处启用垂直堆叠范围。每个范围系统使用自己的计数设置。注意：基础范围（0米）和下方范围（-1米）始终显示以便跳跃时更好可见。",
    },
    
    -- Color options
    circle_color_red = {
        en = "Red",
        ["zh-cn"] = "红色",
    },
    circle_color_green = {
        en = "Green",
        ["zh-cn"] = "绿色",
    },
    circle_color_blue = {
        en = "Blue",
        ["zh-cn"] = "蓝色",
    },
    circle_color_yellow = {
        en = "Yellow",
        ["zh-cn"] = "黄色",
    },
    circle_color_cyan = {
        en = "Cyan",
        ["zh-cn"] = "青色",
    },
    circle_color_magenta = {
        en = "Magenta",
        ["zh-cn"] = "洋红色",
    },
    circle_color_white = {
        en = "White",
        ["zh-cn"] = "白色",
    },
    circle_color_orange = {
        en = "Orange",
        ["zh-cn"] = "橙色",
    },
    circle_color_purple = {
        en = "Purple",
        ["zh-cn"] = "紫色",
    },
    circle_color_teal = {
        en = "Teal",
        ["zh-cn"] = "蓝绿色",
    },
    circle_color_lime = {
        en = "Lime",
        ["zh-cn"] = "酸橙色",
    },
    circle_color_pink = {
        en = "Pink",
        ["zh-cn"] = "粉色",
    },
    circle_color_brown = {
         en = "Brown",
         ["zh-cn"] = "棕色",
    },
    circle_color_black = {
        en = "Black",
        ["zh-cn"] = "黑色",
    },
    circle_color_gray = {
        en = "Gray",
        ["zh-cn"] = "灰色",
    },
    circle_color_silver = {
        en = "Silver",
        ["zh-cn"] = "银色",
    },
    
    -- Auto Circle Outline Settings
    enable_auto_outline = {
        en = "Enable Auto Circle Enemy Outlines",
        ["zh-cn"] = "启用自动范围敌人轮廓",
    },
    enable_auto_outline_description = {
        en = "Outline enemies that fall within the auto-detected explosion radius circle.",
        ["zh-cn"] = "为自动检测爆炸半径范围内的敌人显示轮廓。",
    },
    auto_outline_color = {
        en = "Auto Outline Color",
        ["zh-cn"] = "自动轮廓颜色",
    },
    auto_outline_color_description = {
        en = "Color of the enemy outlines for auto circle radius",
        ["zh-cn"] = "显示自动范围半径敌人轮廓的颜色",
    },
    
    -- Manual Circle Outline Settings
    enable_manual_outline = {
        en = "Enable Manual Circle Enemy Outlines",
        ["zh-cn"] = "启用自定义范围敌人轮廓",
    },
    enable_manual_outline_description = {
        en = "Outline enemies that fall within the manual circle radius.",
        ["zh-cn"] = "为自定义范围半径内的敌人显示轮廓。",
    },
    manual_outline_color = {
        en = "Manual Outline Color",
        ["zh-cn"] = "自定义轮廓颜色",
    },
    manual_outline_color_description = {
        en = "Color of the enemy outlines for manual circle radius",
        ["zh-cn"] = "显示自定义范围半径敌人轮廓的颜色",
    },

    -- Directional highlight controls
    highlight_direction_mode = {
        en = "Highlight Coverage",
        ["zh-cn"] = "高亮覆盖范围",
    },
    highlight_direction_mode_description = {
        en = "Restrict enemy highlighting to the full 360°, only the 180° arc in front of you, or a custom viewport cone.",
        ["zh-cn"] = "将敌人高亮限制为完整360°、仅前方180°弧线或自定义视锥。",
    },
    highlight_direction_full = {
        en = "360° (All Around)",
        ["zh-cn"] = "360°（全方位）",
    },
    highlight_direction_half = {
        en = "180° Forward Arc",
        ["zh-cn"] = "180°前方弧线",
    },
    highlight_direction_viewport = {
        en = "Viewport Cone",
        ["zh-cn"] = "视锥",
    },
    highlight_viewport_angle = {
        en = "Viewport Cone Angle",
        ["zh-cn"] = "视锥角度",
    },
    highlight_viewport_angle_description = {
        en = "Field-of-view in degrees to use when coverage is set to Viewport.",
        ["zh-cn"] = "当覆盖范围设置为视锥时使用的视场角度数。",
    },
    
    -- Override Highlight Settings
    enable_override_outline = {
        en = "Override Enemy Highlight",
        ["zh-cn"] = "覆盖敌人高亮",
    },
    enable_override_outline_description = {
        en = "Apply a highest-priority outline to enemies inside the largest circle once they reach the specified minimum distance.",
        ["zh-cn"] = "一旦敌人达到指定最小距离，对最大范围内的敌人应用最高优先级轮廓。",
    },
    override_outline_color = {
        en = "Override Outline Color",
        ["zh-cn"] = "覆盖轮廓颜色",
    },
    override_outline_color_description = {
        en = "Color used by the override highlight layer.",
        ["zh-cn"] = "覆盖高亮层使用的颜色。",
    },
    override_transparency = {
        en = "Override Circle Transparency",
        ["zh-cn"] = "覆盖范围透明度",
    },
    override_transparency_description = {
        en = "Transparency for override circle (0 = invisible, 100 = fully visible)",
        ["zh-cn"] = "覆盖范围的透明度（0 = 完全透明，100 = 完全可见）",
    },
    override_min_distance = {
        en = "Override Minimum Distance",
        ["zh-cn"] = "覆盖最小距离",
    },
    override_min_distance_description = {
        en = "Only apply the override highlight to enemies at or beyond this distance in meters (0 = immediate).",
        ["zh-cn"] = "仅对达到或超过此距离（米）的敌人应用覆盖高亮（0 = 立即）。",
    },
    override_max_distance = {
        en = "Override Maximum Distance",
        ["zh-cn"] = "覆盖最大距离",
    },
    override_max_distance_description = {
        en = "Limit the override highlight to this distance in meters (0 = use the circle radius).",
        ["zh-cn"] = "将覆盖高亮限制在此距离（米）（0 = 使用范围半径）。",
    },
    
    -- Elite highlight preferences
    enable_elite_outlines = {
        en = "Enable Elite Highlight Layer",
        ["zh-cn"] = "启用精英高亮层",
    },
    enable_elite_outlines_description = {
        en = "Toggle the dedicated elite outline layer. When disabled, elites use the regular circle colors.",
        ["zh-cn"] = "切换专用精英轮廓层。禁用时，精英使用常规范围颜色。",
    },
    elite_color_source = {
        en = "Elite Color Source",
        ["zh-cn"] = "精英颜色源",
    },
    elite_color_source_description = {
        en = "Choose how elite enemies derive their outline color.",
        ["zh-cn"] = "选择精英敌人如何获取其轮廓颜色。",
    },
    elite_color_source_circle = {
        en = "Match Circle Colors",
        ["zh-cn"] = "匹配范围颜色",
    },
    elite_color_source_single = {
        en = "Single Manual Color",
        ["zh-cn"] = "单一自定义颜色",
    },
    elite_color_source_per_circle = {
        en = "Per Circle Colors",
        ["zh-cn"] = "每个范围颜色",
    },
    elite_color_source_per_enemy = {
        en = "Per Enemy (Always Active)",
        ["zh-cn"] = "单个敌人（始终激活）",
    },
    elite_outline_color = {
        en = "Elite Outline Color",
        ["zh-cn"] = "精英轮廓颜色",
    },
    elite_outline_color_description = {
        en = "Fallback color applied to elites when using the single-color source.",
        ["zh-cn"] = "使用单色源时应用于精英的回退颜色。",
    },
    elite_auto_color = {
        en = "Elite Auto Circle Color",
        ["zh-cn"] = "精英自动范围颜色",
    },
    elite_manual_color = {
        en = "Elite Manual Circle Color",
        ["zh-cn"] = "精英自定义范围颜色",
    },
    elite_override_color = {
        en = "Elite Override Color",
        ["zh-cn"] = "精英覆盖颜色",
    },
    elite_outside_color = {
        en = "Elite Outside Color",
        ["zh-cn"] = "精英外部颜色",
    },
    
    -- Elite Highlight Settings
    elite_highlight_mode = {
        en = "Default Highlight Population",
        ["zh-cn"] = "默认高亮群体",
    },
    elite_highlight_mode_description = {
        en = "Quickly choose which enemy categories are eligible for any highlight. Use Custom to fine tune below.",
        ["zh-cn"] = "快速选择哪些敌人类别有资格获得任何高亮。使用自定义在下面微调。",
    },
    highlight_filter_mode = {
        en = "Highlight Filter",
        ["zh-cn"] = "高亮过滤器",
    },
    highlight_filter_mode_description = {
        en = "Fine tune which enemy categories are eligible to receive highlights.",
        ["zh-cn"] = "微调哪些敌人类别有资格接收高亮。",
    },
    elite_highlight_all = {
        en = "All Enemies",
        ["zh-cn"] = "所有敌人",
    },
    elite_highlight_elites_only = {
        en = "Elites Only",
        ["zh-cn"] = "仅精英",
    },
    highlight_filter_elites_only = {
        en = "Elites Only",
        ["zh-cn"] = "仅精英",
    },
    highlight_filter_specials_only = {
        en = "Specials Only",
        ["zh-cn"] = "仅专家敌人",
    },
    highlight_filter_elites_or_specials = {
        en = "Elites or Specials",
        ["zh-cn"] = "精英或专家敌人",
    },
    highlight_filter_elites_specials_monsters = {
        en = "Elites/Specials/Monsters",
        ["zh-cn"] = "精英/专家敌人/怪物",
    },
    highlight_filter_custom = {
        en = "Custom Selection",
        ["zh-cn"] = "自定义选择",
    },
    highlight_filter_all = {
        en = "All Enemies",
        ["zh-cn"] = "所有敌人",
    },
    filter_include_elites = {
        en = "Include Elites",
        ["zh-cn"] = "包括精英",
    },
    filter_include_specials = {
        en = "Include Specials",
        ["zh-cn"] = "包括专家敌人",
    },
    filter_include_monsters = {
        en = "Include Monsters",
        ["zh-cn"] = "包括怪物",
    },
    filter_include_ranged = {
        en = "Include Ranged",
        ["zh-cn"] = "包括远程敌人",
    },
    filter_include_melee = {
        en = "Include Melee",
        ["zh-cn"] = "包括近战敌人",
    },
    filter_include_other = {
        en = "Include Other",
        ["zh-cn"] = "包括其他",
    },
    require_line_of_sight = {
        en = "Require Line of Sight",
        ["zh-cn"] = "需要视线",
    },
    require_line_of_sight_description = {
        en = "Only highlight enemies that are visible (not behind walls). When disabled, all enemies within range are highlighted.",
        ["zh-cn"] = "仅高亮可见的敌人（不在墙后）。禁用时，范围内的所有敌人都会被高亮。",
    },
    
    -- Outside Highlight Settings
    enable_outside_circle = {
        en = "Enable Outside Circle",
        ["zh-cn"] = "启用外部范围",
    },
    enable_outside_circle_description = {
        en = "Show visual circle for the outside radius zone. Independent from outline highlighting.",
        ["zh-cn"] = "显示外部半径区域的视觉范围。独立于轮廓高亮。",
    },
    outside_circle_color = {
        en = "Outside Circle Color",
        ["zh-cn"] = "外部范围颜色",
    },
    outside_circle_color_description = {
        en = "Color for the outside radius circle visual indicator.",
        ["zh-cn"] = "外部半径范围视觉指示器的颜色。",
    },
    outside_transparency = {
        en = "Outside Circle Transparency",
        ["zh-cn"] = "外部范围透明度",
    },
    outside_transparency_description = {
        en = "Transparency for outside circle (0 = invisible, 100 = fully visible)",
        ["zh-cn"] = "外部范围的透明度（0 = 完全透明，100 = 完全可见）",
    },
    outside_extend_detection = {
        en = "Extend Enemy Detection",
        ["zh-cn"] = "扩展敌人检测",
    },
    outside_extend_detection_description = {
        en = "When enabled, extends enemy search to the outside zone even when outline is disabled. This allows auto/manual colors to 'bleed' into the gap between circle edge and outside minimum. Cool visual effect!",
        ["zh-cn"] = "启用时，即使轮廓被禁用，也将敌人搜索扩展到外部区域。这允许自动/自定义颜色'渗透'到范围边缘和外部最小值之间的间隙。很酷的视觉效果！",
    },
    enable_outside_outline = {
        en = "Enable Outside Outline",
        ["zh-cn"] = "启用外部轮廓",
    },
    enable_outside_outline_description = {
        en = "Highlight enemies in the outside radius zone. Independent from circle display.",
        ["zh-cn"] = "高亮外部半径区域内的敌人。独立于范围显示。",
    },
    outside_outline_mode = {
        en = "Outside Outline Mode",
        ["zh-cn"] = "外部轮廓模式",
    },
    outside_outline_mode_description = {
        en = "Choose when to activate outside outline highlighting based on which circles are active.",
        ["zh-cn"] = "根据哪些范围激活来选择何时激活外部轮廓高亮。",
    },
    outside_outline_disabled = {
        en = "Disabled",
        ["zh-cn"] = "禁用",
    },
    outside_outline_alternate = {
        en = "Alternate Color (Always On)",
        ["zh-cn"] = "替代颜色（始终开启）",
    },
    outside_outline_auto = {
        en = "Follow Auto Circle",
        ["zh-cn"] = "跟随自动范围",
    },
    outside_outline_manual = {
        en = "Follow Manual Circle",
        ["zh-cn"] = "跟随自定义范围",
    },
    outside_outline_both = {
        en = "Follow Both Circles",
        ["zh-cn"] = "跟随两个范围",
    },
    outside_outline_color = {
        en = "Outside Outline Color",
        ["zh-cn"] = "外部轮廓颜色",
    },
    outside_outline_color_description = {
        en = "Color used for enemies that fall between the circle edge and the extended radius.",
        ["zh-cn"] = "用于落在范围边缘和扩展半径之间的敌人的颜色。",
    },
    outside_filter_mode = {
        en = "Outside Filter",
        ["zh-cn"] = "外部过滤器",
    },
    outside_filter_mode_description = {
        en = "Restrict outside-zone highlights to specific enemy categories.",
        ["zh-cn"] = "将外部区域高亮限制为特定敌人类别。",
    },
    outside_filter_all = {
        en = "All Enemies",
        ["zh-cn"] = "所有敌人",
    },
    outside_filter_elites = {
        en = "Elites Only",
        ["zh-cn"] = "仅精英",
    },
    outside_filter_elites_specials = {
        en = "Elites & Specials",
        ["zh-cn"] = "精英和特殊敌人",
    },
    outside_filter_specials = {
        en = "Specials Only",
        ["zh-cn"] = "仅特殊敌人",
    },
    outside_filter_monsters = {
        en = "Monsters & Captains",
        ["zh-cn"] = "怪物和队长",
    },
    outside_filter_specials_elites_monsters = {
        en = "Elites/Specials/Monsters",
        ["zh-cn"] = "精英/特殊敌人/怪物",
    },
    outside_filter_ranged = {
        en = "Ranged Threats",
        ["zh-cn"] = "远程威胁",
    },
    outside_min_distance = {
        en = "Outside Minimum Distance",
        ["zh-cn"] = "外部最小距离",
    },
    outside_min_distance_description = {
        en = "Start outside-radius highlighting at this distance (0 = use the circle radius).",
        ["zh-cn"] = "在此距离开始外部半径高亮（0 = 使用范围半径）。",
    },
    outside_max_distance = {
        en = "Outside Maximum Distance",
        ["zh-cn"] = "外部最大距离",
    },
    outside_max_distance_description = {
        en = "Stop outside-radius highlighting once enemies exceed this distance (0 = automatic).",
        ["zh-cn"] = "一旦敌人超过此距离就停止外部半径高亮（0 = 自动）。",
    },

    -- Category colour overrides
    category_color_mode = {
        en = "Category Colour Mode",
        ["zh-cn"] = "分类颜色模式",
    },
    category_color_mode_description = {
        en = "Choose whether enemies use the circle colors, one global color, or category-specific colors.",
        ["zh-cn"] = "选择敌人是使用范围颜色、一个全局颜色还是特定分类颜色。",
    },
    category_color_mode_circle = {
        en = "Match Circle Colors",
        ["zh-cn"] = "匹配范围颜色",
    },
    category_color_mode_single = {
        en = "Single Colour",
        ["zh-cn"] = "单一颜色",
    },
    category_color_mode_per_category = {
        en = "Per Category Colours",
        ["zh-cn"] = "每个分类颜色",
    },
    category_default_color = {
        en = "Default Category Colour",
        ["zh-cn"] = "默认分类颜色",
    },
    category_elite_color = {
        en = "Elite Category Colour",
        ["zh-cn"] = "精英分类颜色",
    },
    category_special_color = {
        en = "Special Category Colour",
        ["zh-cn"] = "特殊分类颜色",
    },
    category_monster_color = {
        en = "Monster Category Colour",
        ["zh-cn"] = "怪物分类颜色",
    },
    category_ranged_color = {
        en = "Ranged Category Colour",
        ["zh-cn"] = "远程分类颜色",
    },
    category_melee_color = {
        en = "Melee Category Colour",
        ["zh-cn"] = "近战分类颜色",
    },

    -- Layer priorities
    priority_override = {
        en = "Priority: Override Layer",
        ["zh-cn"] = "优先级：覆盖层",
    },
    priority_elite = {
        en = "Priority: Elite Layer",
        ["zh-cn"] = "优先级：精英层",
    },
    priority_auto = {
        en = "Priority: Auto Circle Layer",
        ["zh-cn"] = "优先级：自动范围层",
    },
    priority_manual = {
        en = "Priority: Manual Circle Layer",
        ["zh-cn"] = "优先级：自定义范围层",
    },
    priority_outside = {
        en = "Priority: Outside Layer",
        ["zh-cn"] = "优先级：外部层",
    },

    -- Enemy-specific overrides
    enemy_color_overrides = {
        en = "Per-Enemy Colour Overrides",
        ["zh-cn"] = "单个敌人颜色覆盖",
    },
    enemy_color_overrides_description = {
        en = "Optional advanced input. One entry per line: breed:override=red,auto=blue,manual=green,outside=yellow. Prefix with # to add comments.",
        ["zh-cn"] = "可选高级输入。每行一个条目：breed:override=red,auto=blue,manual=green,outside=yellow。使用#前缀添加注释。",
    },

    -- Maintenance
    reset_highlights = {
        en = "Reset Active Outlines",
        ["zh-cn"] = "重置活动轮廓",
    },
    reset_highlights_description = {
        en = "Temporarily toggle to immediately remove all current highlights (turns itself off again).",
        ["zh-cn"] = "临时切换以立即移除所有当前高亮（然后会自动关闭）。",
    },
    
    -- Outline color options
    outline_color_red = {
        en = "Red",
        ["zh-cn"] = "红色",
    },
    outline_color_green = {
        en = "Green",
        ["zh-cn"] = "绿色",
    },
    outline_color_blue = {
        en = "Blue",
        ["zh-cn"] = "蓝色",
    },
    outline_color_yellow = {
        en = "Yellow",
        ["zh-cn"] = "黄色",
    },
    outline_color_cyan = {
        en = "Cyan",
        ["zh-cn"] = "青色",
    },
    outline_color_magenta = {
        en = "Magenta",
        ["zh-cn"] = "洋红色",
    },
    outline_color_white = {
        en = "White",
        ["zh-cn"] = "白色",
    },
    outline_color_orange = {
        en = "Orange",
        ["zh-cn"] = "橙色",
    },
    outline_color_purple = {
        en = "Purple",
        ["zh-cn"] = "紫色",
    },
    outline_color_teal = {
        en = "Teal",
        ["zh-cn"] = "蓝绿色",
    },
    outline_color_lime = {
        en = "Lime",
        ["zh-cn"] = "酸橙色",
    },
    outline_color_pink = {
        en = "Pink",
        ["zh-cn"] = "粉色",
    },
    outline_color_brown = {
        en = "Brown",
        ["zh-cn"] = "棕色",
    },
    outline_color_black = {
        en = "Black",
        ["zh-cn"] = "黑色",
    },
    outline_color_gray = {
        en = "Gray",
        ["zh-cn"] = "灰色",
    },
    outline_color_silver = {
        en = "Silver",
        ["zh-cn"] = "银色",
    },
    outline_color_disabled = {
        en = "Disabled (Never Outline)",
        ["zh-cn"] = "禁用（从不显示轮廓）",
    },
    color_none = {
        en = "None (Use Default)",
        ["zh-cn"] = "无（使用默认）",
    },

    -- Per-Enemy Color Overrides
    enemy_color_renegade_executor = {
        en = "Renegade Crusher",
        ["zh-cn"] = "变节者粉碎者",
    },
    enemy_color_chaos_ogryn_executor = {
        en = "Chaos Ogryn (Crusher)",
        ["zh-cn"] = "粉碎者",
    },
    enemy_color_cultist_mutant = {
        en = "Mutant",
        ["zh-cn"] = "变种人",
    },
    enemy_color_renegade_berzerker = {
        en = "Renegade Mauler",
        ["zh-cn"] = "血痂重锤兵",
    },
    enemy_color_cultist_berzerker = {
        en = "Dreg Mauler",
        ["zh-cn"] = "渣滓重锤兵",
    },
    enemy_color_chaos_ogryn_bulwark = {
        en = "Bulwark",
        ["zh-cn"] = "盾卫",
    },
    enemy_color_renegade_gunner = {
        en = "Scab Gunner",
        ["zh-cn"] = "血痂枪手",
    },
    enemy_color_renegade_rifleman = {
        en = "Scab Shooter",
		["zh-cn"] = "血痂射手",
    },
    enemy_color_cultist_gunner = {
        en = "Dreg Gunner",
        ["zh-cn"] = "渣滓枪手",
    },
    enemy_color_chaos_ogryn_gunner = {
        en = "Reaper",
        ["zh-cn"] = "收割者",
    },
    enemy_color_cultist_flamer = {
        en = "Dreg Tox Flamer",
        ["zh-cn"] = "渣滓毒焰兵",
    },
    enemy_color_renegade_flamer = {
        en = "Scab Flamer",
        ["zh-cn"] = "血痂火焰兵",
    },
    enemy_color_cultist_grenadier = {
        en = "Dreg Tox Bomber",
        ["zh-cn"] = "渣滓毒爆兵",
    },
    enemy_color_renegade_grenadier = {
        en = "Scab Bomber",
        ["zh-cn"] = "血痂轰炸者",
    },
    enemy_color_renegade_sniper = {
        en = "Scab Sniper",
        ["zh-cn"] = "血痂狙击手",
    },
    enemy_color_renegade_netgunner = {
        en = "Scab Trapper",
        ["zh-cn"] = "血痂陷阱手",
    },
    enemy_color_cultist_shocktrooper = {
        en = "Dreg Rager",
        ["zh-cn"] = "渣滓狂暴者",
    },
    enemy_color_renegade_shocktrooper = {
        en = "Scab Rager",
        ["zh-cn"] = "血痂狂暴者",
    },
    enemy_color_cultist_assault = {
        en = "Dreg Stalker (Alt)",
        ["zh-cn"] = "渣滓潜行者（变体）",
    },
    enemy_color_cultist_assaulter = {
        en = "Dreg Stalker",
        ["zh-cn"] = "渣滓潜行者",
    },
    enemy_color_renegade_assault = {
        en = "Scab Stalker",
        ["zh-cn"] = "血痂潜行者",
    },
    enemy_color_chaos_hound = {
        en = "Chaos Hound",
        ["zh-cn"] = "混沌猎犬",
    },
    enemy_color_chaos_poxwalker_bomber = {
        en = "Pox Burster",
        ["zh-cn"] = "瘟疫爆破者",
    },
    enemy_color_cultist_holy_stubber_gunner = {
        en = "Dreg Gunner (Stubber)",
        ["zh-cn"] = "渣滓枪手（短枪）",
    },
    enemy_color_renegade_plasma_gunner = {
        en = "Scab Plasma Gunner",
		["zh-cn"] = "血痂等离子炮手",
    },
    enemy_color_renegade_twin_captain = {
        en = "Scab Captain (Twin)",
		["zh-cn"] = "血痂连长（双子）",
    },
    enemy_color_renegade_twin_captain_two = {
        en = "Scab Captain",
        ["zh-cn"] = "血痂连长",
    },
    enemy_color_cultist_ritualist = {
        en = "Cultist Ritualist",
        ["zh-cn"] = "邪教徒仪式师",
    },
    enemy_color_chaos_plague_ogryn = {
        en = "Plague Ogryn",
        ["zh-cn"] = "瘟疫欧格林",
    },
    enemy_color_chaos_plague_ogryn_sprayer = {
        en = "Bile Troll (Plague Ogryn Sprayer)",
        ["zh-cn"] = "胆汁巨魔（瘟疫欧格林喷射者）",
    },
    enemy_color_chaos_spawn = {
        en = "Chaos Spawn",
        ["zh-cn"] = "混沌魔物",
    },
    enemy_color_chaos_beast_of_nurgle = {
        en = "Beast of Nurgle",
        ["zh-cn"] = "纳垢兽",
    },
    enemy_color_chaos_daemonhost = {
        en = "Daemonhost",
        ["zh-cn"] = "恶魔宿主",
    },
}
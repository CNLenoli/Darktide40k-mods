-- File: scripts/mods/MoarDots/MoarDots_localization.lua
return {
    mod_name                          = {
        en = "MoarDots",
        ["zh-cn"] = "更多标记",
    },
    mod_description                   = {
        en = "Adds vertical health bars to boss enemies only (breeds with is_boss = true).",
        ["zh-cn"] = "仅为Boss敌人添加垂直生命条",
    },
    max_distance_tooltip              = { 
        en = "Maximum distance (metres) to show the marker.",
        ["zh-cn"] = "显示标记的最大距离（米）",
    },
    offset_z_tooltip                  = { 
        en = "Vertical offset above the unit's anchor point (metres).",
        ["zh-cn"] = "单位锚点上方的垂直偏移量（米）",
    },
    screen_clamp_tooltip              = { 
        en = "Clamp the marker to the screen edges when off-screen.",
        ["zh-cn"] = "当标记离开屏幕时，将其固定在屏幕边缘",
    },
    check_los_tooltip                 = { 
        en = "Fade/hide when not in line of sight.",
        ["zh-cn"] = "不在视线范围内时淡出/隐藏",
    },

    -- NEW
    world_marker_scale                = { 
        en = "Marker scale",
        ["zh-cn"] = "标记缩放",
    },
    world_marker_scale_tooltip        = { 
        en = "Overall scale for the MoarDots boss world marker (bars and text). 1.0 = default size.",
        ["zh-cn"] = "MoarDots Boss世界标记（血条和文本）的整体缩放比例。1.0 = 默认大小",
    },

    disable_vanilla_boss_bars         = { 
        en = "Hide vanilla boss health bars",
        ["zh-cn"] = "隐藏原版Boss血条",
    },
    disable_vanilla_boss_bars_tooltip = {
        en = "Disable the default boss health bar HUD widgets. Use only MoarDots world-marker bars.",
        ["zh-cn"] = "禁用默认的Boss血条HUD组件。仅使用模组的竖直标记血条",
    },
}
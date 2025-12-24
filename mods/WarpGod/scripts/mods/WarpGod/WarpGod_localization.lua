local mod = get_mod("WarpGod")

local loc = {
    mod_name = {
        en = "灵能者优化（防自爆、自动散热）",
    },
    mod_description = {
        en = "防自爆、自动散热、自动放大招，注意会和部分mod冲突，比如战斗序列会干扰防自爆功能",
    },
    -- Prevent Psyker Explosion
    prevent_psyker_explosion = {
        en = "防止灵能者自爆",
    },
    prevent_psyker_explosion_enable = {
        en = "启用防止灵能者爆炸功能",
    },
    prevent_psyker_explosion_enable_description = {
        en = "当热量达到100且亚空间解放未激活时禁用法杖左右键和灵能剑附魔以及捏头飞刀技能，以此来防止意外自爆\n防止自爆的效果只有单机正常生效，联机情况下由于延迟偶尔还是会自爆\n如果你想在100时继续捏头，需要关闭这个选项",
    },
    peril_threshold = {
        en = "危险阈值",
    },
    peril_threshold_description = {
        en = "在禁用危险生成攻击之前的最大允许危险。默认值为0.95",
    },
    -- Warp Unbound Bug Fix
    warp_unbound_bug_fix = {
        en = "亚空间解放修复（BUG已修复，不再需要这个功能）",
    },
    warp_unbound_bug_fix_enable = {
        en = "启用亚空间解放修复",
    },
    warp_unbound_bug_fix_enable_description = {
        en = "使用亚空间解放能力时，在一定时间内禁用左键，以此来尽可能的防止玩家自爆（并不能完全防止，偶尔服务器抽风还是会炸）",
    },
    debounce_enter_percentage = {
        en = "防炸输入百分比",
    },
    debounce_enter_percentage_description = {
        en = "在激活亚空间解放之前，任何涨热量的行为都会被禁用。默认值为0.96",
    },
    debounce_exit_time = {
        en = "防炸输出百分比",
    },
    debounce_exit_time_description = {
        en = "在激活亚空间解放快结束的时候，任何涨热量的行为都会被禁用。默认值为0.5秒",
    },
    -- Auto Quell
    auto_quell = {
        en = "自动散热",
    },
    auto_quell_enable = {
        en = "开启自动散热",
    },
    auto_quell_threshold = {
        en = "自动散热阈值",
    },
    auto_quell_threshold_description = {
        en = "默认95热",
    },
    auto_quell_duration = {
        en = "自动散热持续时间",
    },
    auto_quell_duration_description = {
        en = "默认0.5秒",
    },
    -- Auto Ability Activation
    auto_ability = {
        en = "自动释放占卜师的凝视",
    },
    auto_gaze_enable = {
        en = "启用自动开启凝视大招",
    },
    auto_gaze_enable_description = {
        en = "如果你点了亚空间解放，那么只要CD好了，就会自动激活凝视大招",
    },
    auto_vent_enable = {
        en = "自动刺耳尖啸",
    },
    auto_vent_enable_description = {
        en = "当热量达到阈值时（防止灵能者自爆那里设置阈值大小），自动释放排泄尖叫大招\n这个选项意义不大，建议自己控制，50%热量4层火，67热量5层火，84热量六层火",
    },
}

return loc

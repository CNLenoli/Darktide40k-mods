local mod = get_mod("AutoQuell33")

return {
    name = mod:localize("mod_name"),
    description = mod:localize("mod_description"),
    is_togglable = true,
    allow_rehooking = true, -- 启用重挂钩功能
    options = {
        widgets = {
            {
                type = "checkbox",
                setting_id = "enabled",
                default_value = false,
                name = "启用自动散热",
                tooltip = "切换自动散热模组的开启/关闭状态",
            },
            {
                type = "numeric",
                setting_id = "venting_threshold",
                default_value = 97,
                range = { 1, 100 },
                unit_text = "%",
                name = "开始散热阈值",
                tooltip = "启动灵能者散热的热量百分比 (0-100)",
            },
            {
                type = "numeric",
                setting_id = "stop_venting_threshold",
                default_value = 80,
                range = { 0, 100 },
                unit_text = "%",
                name = "停止散热阈值",
                tooltip = "终止灵能者散热的热量充能百分比 (0-100)",
            },
            {
                type = "checkbox",
                setting_id = "prioritize_quelling",
                default_value = true,
                name = "优先散热模式",
                tooltip = "达到阈值时直接中断其他动作，优先进行散热（但不能100%防止你自爆，比如捏头左键长按自动捏到100%热后继续捏自爆）",
            }
        },
    },
}
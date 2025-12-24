return {
    mod_name = {
        en = "Recoil Fix",
        ["zh-cn"] = "后坐力修复",
    },
    mod_description = {
        en = "Fixes movement state transitions that cause jerky gun aiming while shooting.",
        ["zh-cn"] = "修复移动状态转换导致的射击时枪械瞄准抖动问题。",
    },
    debug_mode = {
        en = "Debug",
        ["zh-cn"] = "调试模式",
    },
    recoil_move_lerp = {
        en = "Recoil Movement Speed",
        ["zh-cn"] = "后坐力移动速度",
    },
    recoil_move_lerp_description = {
        en = "Speed at which recoil states blend together when changing movement states (between standing still, moving, and crouch standing still and crouch moving). "..
             "Higher is faster and snappier, lower is slower and smoother."..
             "\n\n[Recommend]: 1.5",
        ["zh-cn"] = "改变移动状态时（在静止站立、移动、蹲伏静止和蹲伏移动之间）后坐力状态混合的速度。"..
                    "数值越高越快越灵敏，数值越低越慢越平滑。"..
                    "\n\n[推荐]: 1.5",
    },
    recoil_reset_lerp = {
        en = "Recoil Reset Speed",
        ["zh-cn"] = "后坐力重置速度",
    },
    recoil_reset_lerp_description = {
        en = "Speed at which recoil resets after 0.1 seconds and looking around. "..
             "Higher is faster and snappier, lower is slower and smoother."..
             "\n\n[Recommend]: 0.5",
        ["zh-cn"] = "0.1秒后和环顾四周时后坐力重置的速度。"..
                    "数值越高越快越灵敏，数值越低越慢越平滑。"..
                    "\n\n[推荐]: 0.5",
    },
}
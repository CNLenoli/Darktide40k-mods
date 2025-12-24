localizations = {
    mod_name = {
        en = "Silent Revving for Chain Weapons",
        ["zh-cn"] = "链锯武器静默协议"
    },
    mod_description = {
        en = "Removes the sound for revving up a chain weapon",
        ["zh-cn"] = "净化链锯武器启动时的亵渎之音"
    },
    -- Settings
    enable_debug_mode = {
        en = "Enable Debug Mode",
        ["zh-cn"] = "激活机魂诊断协议"
    },
    enable_debug_mode_description = {
        en = "Verbose printing for function execution",
        ["zh-cn"] = "输出二进制祝圣仪式的完整祷言日志"
    },
    use_audio = {
        en = "Use Audio Plugin",
        ["zh-cn"] = "启用圣音频段解码器"
    },
    use_audio_description = {
        en = "Enables usage of custom sound effects",
        ["zh-cn"] = "允许调用机械教圣音档案库的定制频率"
    },
    disable_sounds = {
        en = "Sounds to Disable",
        ["zh-cn"] = "需静默的亵渎之音列表"
    },
}

-- -------------
-- Generate Localizations for Subwidget Options
-- -------------
-- Parameter(s):
--      string: setting_id
--      string: localized name (English)
-- Description: Writes options in the localizations table for each sound that can be disabled, along with its 3 options
-- Return: N/A
-- -------------
local function generateLocalizationsForSubwidgetOptions(setting_id, localized_name) 
    localizations[setting_id] = {en = localized_name}
    localizations[setting_id.."_option_1"] = {en = "Not Disabled"}
    -- Add translations like this!                          ----v
    localizations[setting_id.."_option_2"] = {en = "Silenced", ru = "Глубокая глотка"} 
    localizations[setting_id.."_option_3"] = {en = "Random Custom Audio"}
end
generateLocalizationsForSubwidgetOptions("disable_rev_up", "Rev up (Special Action activation)")
generateLocalizationsForSubwidgetOptions("disable_rev_idle", "[NOT WORKING!!!] Rev idle")
generateLocalizationsForSubwidgetOptions("disable_rev_down", "Rev down (Special Action deactivation)")


return localizations

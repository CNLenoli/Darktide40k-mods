--[[
    Author: Igromanru
    Date: 20.11.2024
    Mod Name: Decode Minigame Solver
]]
local mod = get_mod("DecodeMinigameSolver")

local SettingNames = mod:io_dofile("DecodeMinigameSolver/scripts/setting_names")

return {
  mod_name =
  {
    en = "自动完成解码游戏",
  },
  mod_description =
  {
    en = "全自动完成解码小游戏（四排字母，按对一个跳到下一排那个游戏）"
  },
  [SettingNames.EnableMod] = {
    en = "开启"
  },
  [SettingNames.InteractCooldown] = {
    en = "交互冷却时间"
  },
  [SettingNames.InteractCooldownTooltip] = {
    en = "交互之间的等待时间（毫秒）。默认值：150\n需要根据自己网络延迟设置。通常情况下来说设置的大一点更不容易出错"
  },
  [SettingNames.TargetPrecision] = {
    en = "目标精度"
  },
  [SettingNames.TargetPrecisionTooltip] = {
    en = "该值越大，当光标位于符号上时，检测窗口越小。默认值：4\n需要根据自己网络延迟设置。通常情况下来说设置的大一点更不容易出错"
  },
}

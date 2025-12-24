-- dmgtochat_localization.lua
local mod = get_mod("dmgtochat")

local loc = {
  mod_name = {
    en = "Damage to Chat",
    ["zh-cn"] = "结算伤害通报",
  },
  mod_description = {
    en = "Reports each player’s total damage to the chat at mission end.",
    ["zh-cn"] = "在任务结束时将每个玩家的总伤害报告到聊天中。",
  },

  mod_operative = {
    en = "Mod Engaged",
    ["zh-cn"] = "模组启用",
  },
  mod_operative_desc = {
    en = "On to report damage; Off to disable the mod (even while in mission)",
    ["zh-cn"] = "开启以报告伤害；关闭以禁用模组（即使在任务中）",
  },

  make_verbose = {
    en = "Verbose Broadcast",
    ["zh-cn"] = "详细广播",
  },
  make_verbose_desc = {
    en = "Reports on two chat lines; Off uses just one",
    ["zh-cn"] = "在两条聊天行上报告；关闭则只使用一行",
  },

  colored_output = {
    en = "Chromatic Cant",
    ["zh-cn"] = "彩色文本",
  },
  colored_output_desc = {
    en = "Orange report text; Off leaves it white",
    ["zh-cn"] = "橙色报告文本；关闭则为白色",
  },

  mod_limiter = {
    en = "Mod Constraints",
    ["zh-cn"] = "模组限制",
  },

  min_limit = {
    en = "Min Combat Theatre",
    ["zh-cn"] = "最小作战等级",
  },
  min_limit_desc = {
    en = "Minimum level where the mod is operational. Off means no minimum. Cannot be greater than Max Combat Theatre.",
    ["zh-cn"] = "模组运行的最低等级。关闭表示无下限。不能大于最大作战等级。",
  },

  max_limit = {
    en = "Max Combat Theatre",
    ["zh-cn"] = "最大作战等级",
  },
  max_limit_desc = {
    en = "Maximum level where the mod is operational. Off means no maximum. Cannot be less than Min Combat Theatre.",
    ["zh-cn"] = "模组运行的最高等级。关闭表示无上限。不能小于最小作战等级。",
  },

  echo_vox = {
    en = "EchoVox",
    ["zh-cn"] = "仅自己可见",
  },
  echo_vox_desc = {
    en = "Mod output to user only, not the rest of the strike team.",
    ["zh-cn"] = "模组输出仅对用户显示，而非整个打击小组。",
  },

  -- explicit localization for every dropdown key
  Off =                      { en = "Off", ["zh-cn"] = "关闭" },
  Sedition =                 { en = "Sedition", ["zh-cn"] = "叛乱" },
  Uprising =                 { en = "Uprising", ["zh-cn"] = "暴动" },
  Malice =                   { en = "Malice", ["zh-cn"] = "恶意" },
  Heresy =                   { en = "Heresy", ["zh-cn"] = "异端" },
  Damnation =                { en = "Damnation", ["zh-cn"] = "天谴" },
  ["Malice Maelstrom"] =     { en = "Malice Maelstrom", ["zh-cn"] = "恶意漩涡" },
  ["Heresy Maelstrom"] =     { en = "Heresy Maelstrom", ["zh-cn"] = "异端漩涡" },
  ["Damnation Maelstrom"] =  { en = "Damnation Maelstrom", ["zh-cn"] = "天谴漩涡" },
  ["Auric Heresy"] =         { en = "Auric Heresy", ["zh-cn"] = "锐金异端" },
  ["Auric Damnation"] =      { en = "Auric Damnation", ["zh-cn"] = "锐金天谴" },
  ["Auric Maelstrom"] =      { en = "Auric Maelstrom", ["zh-cn"] = "锐金漩涡" },
  ["Havoc ranks 1–10 (Malice)"]  = { en = "Havoc ranks 1–10 (Malice)", ["zh-cn"] = "浩劫等级 1–10 (恶意)" },
  ["Havoc ranks 11–20 (Heresy)"] = { en = "Havoc ranks 11–20 (Heresy)", ["zh-cn"] = "浩劫等级 11–20 (异端)" },
  ["Havoc ranks 21–40 (Damnation)"] = { en = "Havoc ranks 21–40 (Damnation)", ["zh-cn"] = "浩劫等级 21–40 (天谴)" },
}

return loc
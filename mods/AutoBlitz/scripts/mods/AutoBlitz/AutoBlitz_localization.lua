local function cf(text, color_name)
    local color = Color[color_name](255, true)
    return string.format("{#color(%s,%s,%s)}", color[2], color[3], color[4]) .. text .. "{#color(203,203,203)}"
end
-- grenade defaults 手榴弹默认值
local box = 2
local rock = 4
local nuke = 1
local frag = 3
local krak = 2
local smoke = 3
local flame = 3
local shock = 3
local mine = 2
local arbites = 4
local dogsplosion = 3
local flask = 3
local launcher = 2
-- grenade increases 手榴弹增加
local enhanced = 2
local grenadier = 1
 
return {
    -- Mod Details Mod详细信息
    mod_name = {
        en = "AutoBlitz",
        ["zh-cn"] = "自动投掷",
    },
    mod_description = {
        en = "GRENADE OUT",    
        ["zh-cn"] = "自动投掷手榴弹",
    },
    -- Debug
    debug = {
        en = "Debug",
        ["zh-cn"] = "调试模式",
    },
    -- Groups 角色
    adamant = {
        en = cf(Localize("loc_class_adamant_name"),"medium_violet_red"), -- 
        ["zh-cn"] = cf("法务官","medium_violet_red"),
    },
    ogryn = {
        en = cf(Localize("loc_class_ogryn_name"),"ui_ogryn"),
        ["zh-cn"] = cf("欧格林","ui_ogryn"),
    },
    veteran = {
        en =cf(Localize("loc_class_veteran_name"),"ui_veteran"),
        ["zh-cn"] = cf("老兵","ui_veteran"),
    },
    zealot = {
        en = cf(Localize("loc_class_zealot_name"),"ui_zealot"),
        ["zh-cn"] = cf("狂信徒","ui_zealot"),
    },
    -- Global Settings 全局设置
    allow_override = {
        en = "Allow Player Override",
        ["zh-cn"] = "允许玩家覆盖",
    },
    auto_throw_keybind = {
        en = "Auto-Throw Keybind",
        ["zh-cn"] = "自动投掷按键绑定",
    },
    auto_throw_keybind_tooltip = {
        en = "Swaps to and throws grenades. When set, AutoBlitz will not automatically throw grenades unless the keybind is pressed.",
        ["zh-cn"] = "切换并投掷手榴弹。设置后，AutoBlitz 将不会自动投掷手榴弹，除非按下绑定按键。"
    },
    allow_override_tooltip = {
        en = "If enabled, auto-throw can be cancelled by swapping weapons or aiming.",
        ["zh-cn"] = "启用后，切换武器或瞄准可以取消自动投掷",
    },
    -- Grenade Settings 手榴弹设置
    overhand = {
        en = "Overhand",
        ["zh-cn"] = "高抛",
    },
    underhand = {
        en = "Underhand",
        ["zh-cn"] = "低抛",
    },
    -- Box 盒子雷
    box_enabled = {
        en = cf("Big Box of Hurt","ui_ogryn_text"),
        ["zh-cn"] = cf("投弹完毕！（欧格林）","ui_ogryn_text"),
    },
    box_minimum = {
        en = "Minimum Grenades",
        ["zh-cn"] = "最小手榴弹数量",
    },
    box_throw_type = {
        en = "Throw Type",
        ["zh-cn"] = "投掷类型",
    },
    box_tooltip = {
        en = string.format("Must have at least this many grenades to auto-throw.\n\nMaximum Boxes: \nStandard: %d\nEnhanced Blitz: %d", box, box + enhanced),
        ["zh-cn"] = string.format("自动投掷所需的最小手榴弹数量\n\n最大盒子雷: \n标准: %d\n强化闪击: %d", box, box + enhanced),
    },

    -- Rock 投石
    rock_enabled = {
        en = cf("Big Friendly Rock","ui_ogryn_text"),
        ["zh-cn"] = cf("友善大石头（欧格林）","ui_ogryn_text"),
    },
    rock_throw_type = {
        en = "Throw Type",
        ["zh-cn"] = "投掷类型",
    },
    rock_minimum = {
        en = "Minimum Grenades",
        ["zh-cn"] = "最小手榴弹数量",
    },
    rock_tooltip = {
        en = string.format("Must have at least this many grenades to auto-throw.\n\nMaximum Rocks: \nStandard: %d\nEnhanced Blitz: %d", rock, rock + enhanced),
        ["zh-cn"] = string.format("自动投掷所需的最小手榴弹数量\n\n最大石头: \n标准: %d\n强化闪击: %d", rock, rock + enhanced),
 },
    -- Nuke 核弹
    nuke_enabled = {
        en = cf("Frag Bomb","ui_ogryn_text"),
        ["zh-cn"] = cf("破片炸弹（欧格林）","ui_ogryn_text"),
    },
    nuke_throw_type = {
        en = "Throw Type",
        ["zh-cn"] = "投掷类型",
    },
    nuke_minimum = {
        en = "Minimum Grenades",
        ["zh-cn"] = "最小手榴弹数量",
    },
    nuke_tooltip = {
        en = string.format("Must have at least this many grenades to auto-throw.\n\nMaximum Frag Bombs: \nStandard: %d\nEnhanced Blitz: %d", nuke, nuke + enhanced),
        ["zh-cn"] = string.format("自动投掷所需的最小手榴弹数量\n\n最大破片炸弹: \n标准: %d\n强化闪击: %d", nuke, nuke + enhanced),
    },
 
    -- 老兵
    -- Frag 破片手雷
    frag_enabled = {
        en = cf("Shredder Frag Grenade","ui_veteran_text"),
        ["zh-cn"] = cf("粉碎破片手雷（老兵）","ui_veteran_text"),
    },
    frag_throw_type = {
        en = "Throw Type",
        ["zh-cn"] = "投掷类型",
    },
    frag_minimum = {
        en = "Minimum Grenades",
        ["zh-cn"] = "最小手榴弹数量",
    },
    frag_tooltip = {
        en = string.format("Must have at least this many grenades to auto-throw.\n\nMaximum Shredder Frag Grenades: \nStandard/%s: %d/%s\nEnhanced Blitz: %d/%s\n",
        cf("Grenadier", "ui_veteran_text"), frag, cf(frag + grenadier, "ui_veteran_text"), frag + enhanced, cf(frag + grenadier + enhanced, "ui_veteran_text")),
 
        ["zh-cn"] = string.format("自动投掷所需的最小手榴弹数量\n\n最大粉碎破片手雷: \n标准/%s: %d/%s\n强化闪击: %d/%s\n",
        cf("掷弹兵", "ui_veteran_text"), frag, cf(frag + grenadier, "ui_veteran_text"), frag + enhanced, cf(frag + grenadier + enhanced, "ui_veteran_text")),
    },
    -- Krak 克拉克手雷
    krak_enabled = {
        en = cf("Krak Grenade","ui_veteran_text"),
        ["zh-cn"] = cf("穿甲手雷（老兵）","ui_veteran_text"),
    },
    krak_throw_type = {
        en = "Throw Type",
        ["zh-cn"] = "投掷类型",
    },
    krak_minimum = {
        en = "Minimum Grenades",
        ["zh-cn"] = "最小手榴弹数量",
    },
    krak_tooltip = {
        en = string.format("Must have at least this many grenades to auto-throw.\n\nMaximum Krak Grenades: \nStandard/%s: %d/%s\nEnhanced Blitz: %d/%s\n",
        cf("Grenadier", "ui_veteran_text"), frag, cf(krak + grenadier, "ui_veteran_text"), krak + enhanced, cf(krak + grenadier + enhanced, "ui_veteran_text")),
 
        ["zh-cn"] = string.format("自动投掷所需的最小手榴弹数量\n\n最大克拉克穿甲手雷: \n标准/%s: %d/%s\n强化闪击: %d/%s\n",
        cf("掷弹兵", "ui_veteran_text"), frag, cf(frag + grenadier, "ui_veteran_text"), frag + enhanced, cf(frag + grenadier + enhanced, "ui_veteran_text")),
    },
    -- Smoke 烟雾弹
    smoke_enabled = {
        en = cf("Smoke Grenade","ui_veteran_text"),
        ["zh-cn"] = cf("烟雾弹（老兵）","ui_veteran_text"),
    },
    smoke_throw_type = {
        en = "Throw Type",
        ["zh-cn"] = "投掷类型",
    },
    smoke_minimum = {
        en = "Minimum Grenades",
        ["zh-cn"] = "最小手榴弹数量",
    },
    smoke_tooltip = {
        en = string.format("Must have at least this many grenades to auto-throw.\n\nMaximum Smoke Grenades: \nStandard/%s: %d/%s\nEnhanced Blitz: %d/%s\n",
        cf("Grenadier", "ui_veteran_text"), frag, cf(smoke + grenadier, "ui_veteran_text"), smoke + enhanced, cf(smoke + grenadier + enhanced, "ui_veteran_text")),
        ["zh-cn"] = string.format("自动投掷所需的最小手榴弹数量\n\n最大烟雾弹: \n标准/%s: %d/%s\n强化闪击: %d/%s\n",
        cf("掷弹兵", "ui_veteran_text"), frag, cf(frag + grenadier, "ui_veteran_text"), frag + enhanced, cf(frag + grenadier + enhanced, "ui_veteran_text")),
    },
    -- Flame 火焰手雷
    flame_enabled = {
        en = cf("Immolation Grenade","ui_zealot_text"),
        ["zh-cn"] = cf("焚化手雷（狂信者）","ui_zealot_text"),
    },
    flame_throw_type = {
        en = "Throw Type",
        ["zh-cn"] = "投掷类型",
    },
    flame_minimum = {
        en = "Minimum Grenades",
        ["zh-cn"] = "最小手榴弹数量",
    },
    flame_tooltip = {
        en = string.format("Must have at least this many grenades to auto-throw.\n\nMaximum Immolation Grenades: \nStandard: %d\nEnhanced Blitz: %d", flame, flame + enhanced),
        ["zh-cn"] = string.format("自动投掷所需的最小手榴弹数量\n\n最大焚化手雷: \n标准: %d\n强化闪击: %d", flame, flame + enhanced),
    },
    -- Shock 眩晕手雷
    shock_enabled = {
        en = cf("Stunstorm Grenade","ui_zealot_text"),
        ["zh-cn"] = cf("眩晕风暴手雷（狂信者）","ui_zealot_text"),
    },
    shock_throw_type = {
        en = "Throw Type",
        ["zh-cn"] = "投掷类型",
    },
    shock_minimum = {
        en = "Minimum Grenades",
        ["zh-cn"] = "最小手榴弹数量",
    },
    shock_tooltip = {
        en = string.format("Must have at least this many grenades to auto-throw.\n\nMaximum Stunstorm Grenades: \nStandard: %d\nEnhanced Blitz: %d", shock, shock + enhanced),
        ["zh-cn"] = string.format("自动投掷所需的最小手榴弹数量\n\n最大眩晕风暴手雷: \n标准: %d\n强化闪击: %d", shock, shock + enhanced),
    },
    -- Mine 震荡地雷
    mine_enabled = {
        en = cf(Localize("loc_talent_ability_shock_mine"), "pale_violet_red"),
        ["zh-cn"] = cf("震荡地雷（法务官）", "pale_violet_red")
    },
    mine_throw_type = {
        en = "Throw Type",
        ["zh-cn"] = "投掷类型",
    },
    mine_minimum = {
        en = "Minimum Grenades",
        ["zh-cn"] = "最小手榴弹数量",
    },
    mine_tooltip = {
        en = string.format("Must have at least this many grenades to auto-throw.\n\nMaximum %s: \nStandard: %d\nEnhanced Blitz: %d", Localize("loc_talent_ability_shock_mine"), mine, mine + enhanced),
        ["zh-cn"] = string.format("自动投掷所需的最小手榴弹数量\n\n最大震荡地雷: \n标准: %d\n强化闪击: %d", mine, mine + enhanced),
    },
    -- Arbites Grenade 法务官手雷
    arbites_enabled = {
        en = cf(Localize("loc_talent_ability_adamant_grenade"), "pale_violet_red"),
        ["zh-cn"] = cf("法务官手雷", "pale_violet_red")
    },
    arbites_throw_type = {
        en = "Throw Type",
        ["zh-cn"] = "投掷类型",
    },
    arbites_minimum = {
        en = "Minimum Grenades",
        ["zh-cn"] = "最小手榴弹数量",
    },
    arbites_tooltip = {
        en = string.format("Must have at least this many grenades to auto-throw.\n\nMaximum %s: \nStandard: %d\nEnhanced Blitz: %d", Localize("loc_talent_ability_adamant_grenade"), arbites, arbites + enhanced),
        ["zh-cn"] = string.format("自动投掷所需的最小手榴弹数量\n\n最大仲裁官手雷: \n标准: %d\n强化闪击: %d", arbites, arbites + enhanced),
    },
    -- Dogsplosion 远程引爆
    dogsplosion_enabled = {
        en = cf(Localize("loc_talent_ability_detonate"), "pale_violet_red"),
        ["zh-cn"] = cf("远程引爆（法务官）", "pale_violet_red")
    },
    dogsplosion_enabled_tooltip = {
        en = string.format("Automatically triggers %s when the conditions below are met. \n\nAt least one of the following settings must be enabled to use this feature: \nRequire Minimum Enemy Count \nRequire Pounce",cf(Localize("loc_talent_ability_detonate"), "pale_violet_red")),
        ["zh-cn"] = "满足以下条件时自动触发远程引爆。\n\n必须启用以下至少一个设置才能使用此功能:\n要求最小敌人数量\n要求扑击"
    },
    dogsplosion_use_threshold = {
        en = "Require Minimum Enemy Count",
        ["zh-cn"] = "要求最小敌人数量"
    },
    dogsplosion_use_threshold_tooltip = {
        en = "When enabled, detonation will only take place if ANY of the enemy counts below are met. \nOnly enemies within the detonation radius are counted.",
        ["zh-cn"] = "启用后，只有当满足以下任何敌人数量条件时才会触发爆炸。\n只计算爆炸半径内的敌人。"
    },
    dogsplosion_enemy_threshold = {
        en = "Total Enemies",
        ["zh-cn"] = "总敌人数量"
    },
    dogsplosion_elite_threshold = {
        en = "Total Elites",
        ["zh-cn"] = "精英敌人数量"
    },
    dogsplosion_special_threshold = {
        en = "Total Specialists",
        ["zh-cn"] = "专家敌人数量"
    },
    dogsplosion_boss_threshold = {
        en = "Total Bosses",
        ["zh-cn"] = "首领数量"
    },
    dogsplosion_allow_daemonhost = {
        en = "Allow Detonation Near Sleeping Daemonhosts",
        ["zh-cn"] = "允许在沉睡恶魔宿主附近引爆"
    },
    dogsplosion_pounce_only = {
        en = "Require Pounce",
        ["zh-cn"] = "要求扑击"
    },
    dogsplosion_require_tag = {
        en = "Require Tag",
        ["zh-cn"] = "要求标记"
    },
    dogsplosion_require_tag_tooltip = {
        en = string.format("This setting only applies when Require Pounce is enabled. \nIf enabled, a command tag must also be present when the pounce occurs."),
        ["zh-cn"] = "此设置仅在启用'要求扑击'时生效。\n启用后，扑击发生时必须存在指令标记。"
    },
    dogsplosion_cooldown = {
        en = "Cooldown",
        ["zh-cn"] = "冷却时间"
    },
    dogsplosion_minimum = {
        en = "Minimum Charges",
        ["zh-cn"] = "最小充能数"
    },
    dogsplosion_minimum_tooltip = {
        en = string.format("Must have at least this many charges to auto-trigger.\n\nMaximum %s: \nStandard: %d\nEnhanced Blitz: %d", Localize("loc_talent_ability_detonate"), dogsplosion, dogsplosion + enhanced),
        ["zh-cn"] = string.format("自动触发所需的最小充能数\n\n最大远程引爆: \n标准: %d\n强化闪击: %d", dogsplosion, dogsplosion + enhanced),
    },
    -- Hive Scum 巢都渣滓
    broker = {
        en = cf(Localize("loc_class_broker_name"), "ui_toughness_default"),
        ["zh-cn"] = cf("巢都渣滓", "ui_toughness_default"),
    },
    flask_enabled = {
        en = cf(Localize("loc_talent_broker_blitz_tox_grenade"), "ui_toughness_medium"),
        ["zh-cn"] = cf("化学手雷（巢都渣滓）", "ui_toughness_medium"),
    },
    flask_minimum = {
        en = "Minimum Grenades",
        ["zh-cn"] = "最小手榴弹数量",
    },
    flask_throw_type = {
        en = "Throw Type",
        ["zh-cn"] = "投掷类型",
    },
    flask_tooltip = {
        en = string.format("Must have at least this many grenades to auto-throw.\n\nMaximum %s: \nStandard: %d\nEnhanced Blitz: %d", Localize("loc_talent_broker_blitz_tox_grenade"), flask, flask + enhanced),
        ["zh-cn"] = string.format("自动投掷所需的最小手榴弹数量\n\n最大化学手雷: \n标准: %d\n强化闪击: %d", flask, flask + enhanced),
    },
    launcher_enabled = {
        en = cf(Localize("loc_talent_broker_blitz_missile_launcher"), "ui_toughness_medium"),
        ["zh-cn"] = cf("火箭发射器（巢都渣滓）", "ui_toughness_medium"),
    },
    launcher_minimum = {
        en = "Minimum Missiles",
        ["zh-cn"] = "最小导弹数量",
    },
    launcher_tooltip = {
        en = string.format("Must have at least this many missiles to auto-launch.\n\nMaximum %s: \nStandard: %d\nEnhanced Blitz: %d", Localize("loc_talent_broker_blitz_missile_launcher"), launcher, launcher + enhanced),
        ["zh-cn"] = string.format("自动发射所需的最小导弹数量\n\n最大导弹发射器: \n标准: %d\n强化闪击: %d", launcher, launcher + enhanced),
    }
}
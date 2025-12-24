local mod = get_mod("RULocalizationFIXStores")
local WTL = get_mod("WhatTheLocalization")

mod.localization_templates = {
-- Перевёл и исправил xsSplater

-- ==============================================================МАГАЗИНЫ
-- ==================================================ОРУЖЕЙНАЯ
{	id = "store_armoury_exchange_intro_decs_ext_ru",
	loc_keys = {"loc_mastery_crafting_sacrifice_weapon_title",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "牺牲武器" end},
{	id = "store_armoury_exchange_intro_decs_ext_ru",
	loc_keys = {"loc_credits_vendor_view_intro_description",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "赞美欧姆尼赛亚，我们这次也从战场中找回了不少好东西……不要问之前是谁的，牺牲是帝国的基石，生命是帝皇的货币……" end},
{	id = "store_armoury_exchange_buy_ext_ru",
	loc_keys = {"loc_credits_vendor_view_option_buy",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "想知道有什么好货？来看看吧……" end},
{	id = "store_armoury_exchange_brunt_ext_ru",
	loc_keys = {"loc_credits_goods_vendor_title_text",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "你想要定制一个武器基底？我们有不少优秀的学徒……" end},
{	id = "store_armoury_exchange_brunt_decs_ext_ru",
	loc_keys = {"loc_credits_goods_vendor_description_text",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "购买你选择的武器." end},
-- ==================================================КУЗНИЦА
{	id = "hud_hadron_craft0_ext_ru",
	loc_keys = {"loc_crafting_item_modifications_description",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "你最多只能对祝福与专长进行两次改造，改造两个祝福？改造两个专长？或者一个祝福一个专长？" end},
{	id = "hud_hadron_craft1_ext_ru",
	loc_keys = {"loc_crafting_item_modifications_text",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "修改次数" end},
{	id = "hud_hadron_craft2_ext_ru",
	loc_keys = {"loc_crafting_reroll_perk_option",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "修改专长" end},
-- ==================================================КОНТРАКТЫ МЕЛКА
{	id = "contract_melk_intro_decs_ext_ru",
	loc_keys = {"loc_contract_view_intro_description",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "努力完成任务吧，你会得到帝皇的赏赐" end},
{	id = "contract_melk_reward_label_ext_ru",
	loc_keys = {"loc_contracts_contract_reward_label",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "完成全部任务奖励1000周常币" end},
{	id = "contract_melk_gen_goods_rand_rang_weap_ext_ru",
	loc_keys = {"loc_contracts_view_general_goods_random_ranged_weapon",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "未知的远程武器" end},
{	id = "contract_melk_gen_goods_rand_gadget_ext_ru",
	loc_keys = {"loc_contracts_view_general_goods_random_gadget_defensive",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "未知的饰品" end},
-- ____________________________________________________Задания
{	id = "contract_melk_task0_ext_ru",
	loc_keys = {"loc_contracts_task_label_kill_bosses"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "杀死{count:%d}个BOSS级敌人" end},
{	id = "contract_melk_task1_ext_ru",
	loc_keys = {"loc_contracts_task_label_collect_resources"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "收集{count:%s}单位的{kind:%s}" end},
{	id = "contract_melk_task2_ext_ru",
	loc_keys = {"loc_contracts_task_label_kill_minions"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "使用{weapon_type:%s}武器杀死{count:%d}个{enemy_type:%s}阵营的敌人 " end},
{	id = "contract_melk_task3_ext_ru",
	loc_keys = {"loc_contracts_task_label_complete_missions"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "成功完成{count:%d}次任务" end},
{	id = "contract_melk_task4_ext_ru",
	loc_keys = {"loc_contracts_task_label_complete_mission_no_death"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "在没有玩家彻底死亡的情况下完成{#color(255,11,11)}{count:%d}{#reset()}次任务（难度极高的任务，3个以上不是开黑建议换别的）" end},
{	id = "contract_melk_task5_ext_ru",
	loc_keys = {"loc_contracts_task_label_collect_pickups"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "收集{#color(255,55,255)}{count:%s}{#reset()}本{kind:%s}（非常烦人的任务建议换别的）" end},
--{{	id = "loc_circumstance_flash_mission_02",
--{	loc_keys = {"loc_circumstance_flash_mission_02_description"},
--{	locales = {"zh-cn",},
--{	handle_func = function(locale, value)
--{	return "专家刷新率提升；敌人有概率获得“纳垢赐福”，" end},
{	id = "loc_circumstance_toxic_gas_less_resistance_1",
	loc_keys = {"loc_circumstance_toxic_gas_less_resistance_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "低浓度瘟疫毒气{#color(0,255,0)}多治疗针{#reset()}" end},
{	id = "loc_circumstance_toxic_gas_less_resistance",
	loc_keys = {"loc_circumstance_toxic_gas_less_resistance_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "前方检测到高浓度莫比亚瘟疫Zetaphyte-13及少量异端\n{#color(138,43,226)}瘟疫毒气{#reset()}：持续16~20秒，毒气对玩家8腐蚀每0.75s；毒气对敌人眼睛发绿光持续6秒，获得20%伤害抗性、移速+30%（连长、特感不加速，变种人加速）、质量X250%（更容易卡刀）" end},
{	id = "loc_circumstance_darkness",
	loc_keys = {"loc_circumstance_darkness_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(255,0,0)}停电{#reset()}，除了特感和boss之外的敌人视野降低50%，恶魔宿主和瘟疫行尸群刷新率增加最多6个" end},
{	id = "loc_circumstance_darkness_less_resistance",
	loc_keys = {"loc_circumstance_darkness_less_resistance_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "根据报告显示,你们在地面上遇到的敌人会更少，他们将利用黑暗来赢取优势。\n{#color(255,0,0)}停电{#reset()}，除了特感和boss之外的敌人视野降低50%，恶魔宿主和瘟疫行尸群刷新率增加最多6个" end},
{	id = "loc_circumstance_ventilation_purge_less_resistance",
	loc_keys = {"loc_circumstance_ventilation_purge_less_resistance_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "根据苦艾特工的报告,敌人在任务区域的密集度降低了。\n{#color(255,0,0)}浓雾{#reset()}，除了特感和boss之外的敌人视野降低30%" end},
{	id = "loc_circumstance_ventilation_purge_with_snipers_less_resistance",
	loc_keys = {"loc_circumstance_ventilation_purge_with_snipers_less_resistance_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "根据苦艾特工的报告,敌人在任务区域的密集度降低了。但狙击手的数量有所增加，不要自大了\n{#color(255,0,0)}浓雾{#reset()}，除了特感和boss之外的敌人视野降低30%" end},
{	id = "loc_circumstance_flash_mission_01",
	loc_keys = {"loc_circumstance_flash_mission_01_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "更多专家。\n{#color(255,0,0)}怪物专家{#reset()}：每次刷特感都有20%几率刷血量上限降低60%的弱化BOSS，每次最多刷2个。BUG：不一定是虚弱boss" end},
{	id = "loc_circumstance_flash_mission_02",
	loc_keys = {"loc_circumstance_flash_mission_02_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "更多专家。\n{#color(255,0,0)}纳垢的祝福{#reset()}：敌人身上发绿，35%伤害抗性，移速加25%（连长、Boss、特感不加速，变种人加速），远程敌人的远程攻击动画加快20%并且弹夹翻倍让每次开火次数翻倍，踉跄抗性加200%（除了欧格林撞击、嘲讽，老兵战吼的强制踉跄外，其他手段难以踉跄）" end},
{	id = "loc_circumstance_flash_mission_03",
	loc_keys = {"loc_circumstance_flash_mission_03_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "更多专家。狩猎场。" end},
{	id = "loc_circumstance_flash_mission_04_1", --大漩涡任务I-E-F
	loc_keys = {"loc_circumstance_flash_mission_04_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "大漩涡任务I-E-F{#color(0,255,0)}强化冷却{#reset()}" end},
{	id = "loc_circumstance_flash_mission_04", --大漩涡任务I-E-F
	loc_keys = {"loc_circumstance_flash_mission_04_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "狩猎场。\n{#color(255,0,0)}纳垢的祝福{#reset()}：敌人身上发绿，35%伤害抗性，移速加25%（连长、Boss、特感不加速，变种人加速），远程敌人的远程攻击动画加快20%并且弹夹翻倍让每次开火次数翻倍，踉跄抗性加200%（除了欧格林撞击、嘲讽，老兵战吼的强制踉跄外，其他手段难以踉跄）\n{#color(0,255,0)}强化冷却{#reset()}：主动大招冷却降低20%，加法叠加" end},
{	id = "loc_circumstance_flash_mission_05", -- 大漩涡任务A-I-I
	loc_keys = {"loc_circumstance_flash_mission_05_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "更多专家\n{#color(255,0,0)}停电{#reset()}，除了特感和boss之外的敌人视野降低50%，恶魔宿主和瘟疫行尸群刷新率增加最多6个\n{#color(255,0,0)}怪物专家{#reset()}：每次刷特感都有20%几率刷血量上限降低60%的弱化BOSS，每次最多刷2个。BUG：不一定是虚弱boss" end},
{	id = "loc_circumstance_flash_mission_06", --大漩涡任务 B-I-IV
	loc_keys = {"loc_circumstance_flash_mission_06_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "更多专家，更多狙击手\n{#color(255,0,0)}浓雾{#reset()}，除了特感和boss之外的敌人视野降低30%" end},
{	id = "loc_circumstance_flash_mission_07_1", --大漩涡任务C-I-VI
	loc_keys = {"loc_circumstance_flash_mission_07_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "大漩涡任务C-I-VI（{#color(255,0,0)}弹药荒{#reset()}）" end},
{	id = "loc_circumstance_flash_mission_07", --大漩涡任务C-I-VI
	loc_keys = {"loc_circumstance_flash_mission_07_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "更多专家。\n{#color(255,0,0)}近战血痂{#reset()}：不会出现渣滓敌人，近战血痂（狂战、大小罐头）刷新率大幅度提升，降低血痂炮手、枪兵刷新率，不影响特感\n{#color(255,0,0)}弹药荒：{#reset()}地图中不会刷新弹药箱、大小弹药包" end},
{	id = "loc_circumstance_flash_mission_08_1", --大漩涡任务I-III-VII-F
	loc_keys = {"loc_circumstance_flash_mission_08_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "大漩涡任务I-III-VII-F{#color(0,255,0)}强化冷却{#reset()}" end},
{	id = "loc_circumstance_flash_mission_08", --大漩涡任务I-III-VII-F
	loc_keys = {"loc_circumstance_flash_mission_08_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "更多专家。狩猎场。变种人。\n{#color(0,255,0)}强化冷却{#reset()}：主动大招冷却降低20%，加法叠加" end},
{	id = "loc_circumstance_flash_mission_09_1", --大漩涡任务 B-VIII-V-F
	loc_keys = {"loc_circumstance_flash_mission_09_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "大漩涡任务B-VIII-V-F{#color(0,255,0)}强化冷却{#reset()}" end},
{	id = "loc_circumstance_flash_mission_09", --大漩涡任务 B-VIII-V-F
	loc_keys = {"loc_circumstance_flash_mission_09_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "只有血痂阵营。主要为远程敌人。\n{#color(255,0,0)}浓雾{#reset()}，除了特感和boss之外的敌人视野降低30%\n{#color(0,255,0)}强化冷却{#reset()}：主动大招冷却降低20%，加法叠加" end},
{	id = "loc_circumstance_flash_mission_10_1", --大漩涡任务I-II-V-E-G
	loc_keys = {"loc_circumstance_flash_mission_10_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "大漩涡任务I-II-V-E-G{#color(0,255,0)}强化闪击{#reset()}" end},	
{	id = "loc_circumstance_flash_mission_10", --大漩涡任务I-II-V-E-G
	loc_keys = {"loc_circumstance_flash_mission_10_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "更多专家。只有血痂阵营。\n{#color(255,0,0)}纳垢的祝福{#reset()}：敌人身上发绿，35%伤害抗性，移速加25%（连长、Boss、特感不加速，变种人加速），远程敌人的远程攻击动画加快20%并且弹夹翻倍让每次开火次数翻倍，踉跄抗性加200%（除了欧格林撞击、嘲讽，老兵战吼的强制踉跄外，其他手段难以踉跄）\n{#color(255,0,0)}怪物专家{#reset()}：每次刷特感都有20%几率刷血量上限降低60%的弱化BOSS，每次最多刷2个。BUG：不一定是虚弱boss\n{#color(0,255,0)}强化闪击{#reset()}：手雷飞刀飞镖等投掷物上限+2，飞镖捏头热量降低50%，电手、狗爆无加成" end},	
{	id = "loc_circumstance_flash_mission_11_1", --大漩涡任务D-I-IV-IX-G
	loc_keys = {"loc_circumstance_flash_mission_11_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "大漩涡任务D-I-IV-IX-G{#color(0,255,0)}强化闪击{#reset()}" end},
{	id = "loc_circumstance_flash_mission_11", --大漩涡任务D-I-IV-IX-G
	loc_keys = {"loc_circumstance_flash_mission_11_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "更多专家。狙击手。额外的瘟疫爆者。额外的炸药桶\n{#color(0,255,0)}强化闪击{#reset()}：手雷上限+2，飞镖捏头热量降低50%，电手、狗爆无加成" end},
{	id = "loc_circumstance_flash_mission_12_1", --大漩涡任务D-III-VII-IX-G
	loc_keys = {"loc_circumstance_flash_mission_12_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "大漩涡任务D-III-VII-IX-G{#color(0,255,0)}强化闪击{#reset()}" end},
{	id = "loc_circumstance_flash_mission_12", --大漩涡任务D-III-VII-IX-G
	loc_keys = {"loc_circumstance_flash_mission_12_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "狩猎场、更多变种人、更多瘟疫爆者、更多炸药桶\n{#color(0,255,0)}强化闪击{#reset()}：手雷飞刀飞镖等投掷物上限+2，飞镖捏头热量降低50%，电手、狗爆无加成" end},
{	id = "loc_circumstance_flash_mission_13_1",--大漩涡任务I-IX-E-F
	loc_keys = {"loc_circumstance_flash_mission_13_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "大漩涡任务I-IX-E-F{#color(0,255,0)}强化冷却{#reset()}" end},	
{	id = "loc_circumstance_flash_mission_13", --大漩涡任务I-IX-E-F
	loc_keys = {"loc_circumstance_flash_mission_13_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "更多专家。变种人\n{#color(255,0,0)}纳垢的祝福{#reset()}：敌人身上发绿，35%伤害抗性，移速加25%（连长、Boss、特感不加速，变种人加速），远程敌人的远程攻击动画加快20%并且弹夹翻倍让每次开火次数翻倍，踉跄抗性加200%（除了欧格林撞击、嘲讽，老兵战吼的强制踉跄外，其他手段难以踉跄）\n{#color(0,255,0)}强化冷却{#reset()}：主动大招冷却降低20%，加法叠加" end},	
{	id = "loc_circumstance_flash_mission_14",
	loc_keys = {"loc_circumstance_flash_mission_14_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "游荡敌人替换为盾卫+狂战、粉碎+炮手，等精英组合，更多欧格林、更多精英、更多BOSS，无休息期" end},	
{	id = "loc_circumstance_flash_mission_15_1", --大漩涡任务E-I
	loc_keys = {"loc_circumstance_flash_mission_15_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "大漩涡任务E-I{#color(0,255,0)}多治疗针{#reset()}" end},
{	id = "loc_circumstance_flash_mission_15", --大漩涡任务E-I
	loc_keys = {"loc_circumstance_flash_mission_15_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "更多专家、更多精英\n{#color(138,43,226)}瘟疫毒气{#reset()}：持续16~20秒，毒气对玩家8腐蚀每0.75s；毒气对敌人眼睛发绿光持续6秒，获得20%伤害抗性、移速+30%（连长、特感不加速，变种人加速）、质量X250%（更容易卡刀）" end},
{	id = "loc_circumstance_flash_mission_16_1", --大漩涡任务E-I-III-VII
	loc_keys = {"loc_circumstance_flash_mission_16_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "大漩涡任务E-I-III-VII{#color(0,255,0)}多治疗针{#reset()}" end},
{	id = "loc_circumstance_flash_mission_16", --大漩涡任务E-I-III-VII
	loc_keys = {"loc_circumstance_flash_mission_16_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "更多专家、变异人、狩猎场\n{#color(138,43,226)}瘟疫毒气{#reset()}：持续16~20秒，毒气对玩家8腐蚀每0.75s；毒气对敌人眼睛发绿光持续6秒，获得20%伤害抗性、移速+30%（连长、特感不加速，变种人加速）、质量X250%（更容易卡刀），{#color(0,255,0)}多治疗针{#reset()}（浩劫不刷）" end},
{	id = "loc_circumstance_flash_mission_17_1", --大漩涡任务E-H-I-XIV-XV
	loc_keys = {"loc_circumstance_flash_mission_17_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "大漩涡任务E-H-I-XIV-XV{#color(0,255,0)}多治疗针{#reset()}" end},	
{	id = "loc_circumstance_flash_mission_17", --大漩涡任务E-H-I-XIV-XV
	loc_keys = {"loc_circumstance_flash_mission_17_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "更多专家、游荡敌人替换为盾卫+狂战、粉碎+炮手，等精英组合。仅渣滓\n{#color(138,43,226)}瘟疫毒气{#reset()}：持续16~20秒，毒气对玩家8腐蚀每0.75s；毒气对敌人眼睛发绿光持续6秒，获得20%伤害抗性、移速+30%（连长、特感不加速，变种人加速）、质量X250%（更容易卡刀）\n{#color(255,0,0)}纳垢的祝福{#reset()}：敌人身上发绿，35%伤害抗性，移速加25%（连长、Boss、特感不加速，变种人加速），远程敌人的远程攻击动画加快20%并且弹夹翻倍让每次开火次数翻倍，踉跄抗性加200%（除了欧格林撞击、嘲讽，老兵战吼的强制踉跄外，其他手段难以踉跄）" end},	
{	id = "loc_circumstance_flash_mission_18_1", --大漩涡任务J-I-II-IV
	loc_keys = {"loc_circumstance_flash_mission_18_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "大漩涡任务J-I-II-IV{#color(0,255,0)}多治疗针{#reset()}" end},	
{	id = "loc_circumstance_flash_mission_18", --大漩涡任务J-I-II-IV
	loc_keys = {"loc_circumstance_flash_mission_18_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "更多专家。狙击手\n{#color(138,43,226)}瘟疫毒气{#reset()}：持续16~20秒，毒气对玩家8腐蚀每0.75s；毒气对敌人眼睛发绿光持续6秒，获得20%伤害抗性、移速+30%（连长、特感不加速，变种人加速）、质量X250%（更容易卡刀）\n{#color(255,0,0)}怪物专家{#reset()}：每次刷特感都有20%几率刷血量上限降低60%的弱化BOSS，每次最多刷2个。BUG：不一定是虚弱boss" end},	
{	id = "loc_circumstance_flash_mission_19_1", --大漩涡任务J-I-Il-VI
	loc_keys = {"loc_circumstance_flash_mission_19_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "大漩涡任务J-I-II-VI{#color(0,255,0)}多治疗针{#reset()}" end},
{	id = "loc_circumstance_flash_mission_19", --大漩涡任务J-I-Il-VI
	loc_keys = {"loc_circumstance_flash_mission_19_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "更多专家、更多近战敌人\n{#color(138,43,226)}瘟疫毒气{#reset()}：持续16~20秒，毒气对玩家8腐蚀每0.75s；毒气对敌人眼睛发绿光持续6秒，获得20%伤害抗性、移速+30%（连长、特感不加速，变种人加速）、质量X250%（更容易卡刀）\n{#color(255,0,0)}怪物专家{#reset()}：每次刷特感都有20%几率刷血量上限降低60%的弱化BOSS，每次最多刷2个。BUG：不一定是虚弱boss" end},
{	id = "loc_circumstance_six_one_flash_mission_01", --大漩涡任务X-III
	loc_keys = {"loc_circumstance_six_one_flash_mission_01_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "游荡敌人替换为盾卫+狂战、粉碎+炮手等精英组合，根据玩家行近距离而动态刷尸潮、专家、boss，专家刷新上限增加，敌人踉跄阈值提升，没有休息期" end},
{	id = "loc_circumstance_six_one_flash_mission_02", --大漩涡任务B-XIII
	loc_keys = {"loc_circumstance_six_one_flash_mission_02_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "游荡敌人替换为盾卫+狂战、粉碎+炮手等精英组合，根据玩家行近距离而动态刷尸潮、专家、boss，专家刷新上限增加，敌人踉跄阈值提升，没有休息期\n{#color(255,0,0)}浓雾{#reset()}，除了特感和boss之外的敌人视野降低30%" end},
{	id = "loc_circumstance_six_one_flash_mission_03", --大漩涡任务 A-XIII
	loc_keys = {"loc_circumstance_six_one_flash_mission_03_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "游游荡敌人替换为盾卫+狂战、粉碎+炮手等精英组合，根据玩家行近距离而动态刷尸潮、专家、boss，专家刷新上限增加，敌人踉跄阈值提升，没有休息期\n{#color(255,0,0)}停电{#reset()}，除了特感和boss之外的敌人视野降低50%，恶魔宿主和瘟疫行尸群刷新率增加最多6个" end},
{	id = "loc_circumstance_six_one_flash_mission_04", --大漩涡任务 I-XIII
	loc_keys = {"loc_circumstance_six_one_flash_mission_04_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "游荡敌人替换为盾卫+狂战、粉碎+炮手等精英组合，根据玩家行近距离而动态刷尸潮、专家、boss（刷新间隔降低），每隔5~7分钟额外刷一波随机类型的多个专家潮，专家刷新上限增加，敌人踉跄阈值提升，没有休息期" end},
{	id = "loc_circumstance_nurgle_explosion_01",
	loc_keys = {"loc_circumstance_nurgle_explosion_01_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(255,0,0)}变异惧妖{#reset()}：除了boss、狗、自爆、牛、小僵尸、霰弹枪手外的敌人，有10%几率刷出脑袋上长角的类型，特感则是20%几率。以火杖之外的远程武器（包括飞刀捏头）命中敌人头部会造高额倍率的伤害（罐头也能轻易爆头击杀），对这种敌人以爆头造成击杀，会产生半径1米的爆炸效果，对敌人造成100点爆炸伤害，对玩家只有击飞效果不造成任何伤害\n{#color(0,255,0)}近战、爆炸、Dot、远程命中身体击杀不爆炸{#reset()}\n{#color(255,0,0)}纳垢狂潮{#reset()}：每次刷特感都有20%几率刷纳垢兽，CD90~600秒，并且会刷最多6个额外的瘟疫行尸尸潮" end},	
{	id = "loc_circumstance_nurgle_explosion_02",
	loc_keys = {"loc_circumstance_nurgle_explosion_02_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "预计会出现大量异端和猎犬\n{#color(255,0,0)}变异惧妖{#reset()}：除了boss、狗、自爆、牛、小僵尸、霰弹枪手外的敌人，有10%几率刷出脑袋上长角的类型，特感则是20%几率。以火杖之外的远程武器（包括飞刀捏头）命中敌人头部会造高额倍率的伤害（罐头也能轻易爆头击杀），对这种敌人以爆头造成击杀，会产生半径1米的爆炸效果，对敌人造成100点爆炸伤害，对玩家只有击飞效果不造成任何伤害\n{#color(0,255,0)}近战、爆炸、Dot、远程命中身体击杀不爆炸{#reset()}\n{#color(255,0,0)}纳垢狂潮{#reset()}：每次刷特感都有20%几率刷纳垢兽，CD90~600秒，并且会刷最多6个额外的瘟疫行尸尸潮" end},	
{	id = "loc_circumstance_nurgle_explosion_03",
	loc_keys = {"loc_circumstance_nurgle_explosion_03_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "敌人数量非常多\n{#color(255,0,0)}变异惧妖{#reset()}：除了boss、狗、自爆、牛、小僵尸、霰弹枪手外的敌人，有10%几率刷出脑袋上长角的类型，特感则是20%几率。以火杖之外的远程武器（包括飞刀捏头）命中敌人头部会造高额倍率的伤害（罐头也能轻易爆头击杀），对这种敌人以爆头造成击杀，会产生半径1米的爆炸效果，对敌人造成100点爆炸伤害，对玩家只有击飞效果不造成任何伤害\n{#color(0,255,0)}近战、爆炸、Dot、远程命中身体击杀不爆炸{#reset()}\n{#color(255,0,0)}纳垢狂潮{#reset()}：每次刷特感都有20%几率刷纳垢兽，CD90~600秒，并且会刷最多6个额外的瘟疫行尸尸潮" end},	
{	id = "loc_circumstance_nurgle_explosion_04",
	loc_keys = {"loc_circumstance_nurgle_explosion_04_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "敌人数量非常多\n{#color(255,0,0)}停电{#reset()}，除了特感和boss之外的敌人视野降低50%，恶魔宿主和瘟疫行尸群刷新率增加最多6个\n{#color(255,0,0)}变异惧妖{#reset()}：除了boss、狗、自爆、牛、小僵尸、霰弹枪手外的敌人，有10%几率刷出脑袋上长角的类型，特感则是20%几率。以火杖之外的远程武器（包括飞刀捏头）命中敌人头部会造高额倍率的伤害（罐头也能轻易爆头击杀），对这种敌人以爆头造成击杀，会产生半径1米的爆炸效果，对敌人造成100点爆炸伤害，对玩家只有击飞效果不造成任何伤害\n{#color(0,255,0)}近战、爆炸、Dot、远程命中身体击杀不爆炸{#reset()}\n{#color(255,0,0)}纳垢狂潮{#reset()}：每次刷特感都有20%几率刷纳垢兽，CD90~600秒，并且会刷最多6个额外的瘟疫行尸尸潮" end},	
{	id = "loc_circumstance_nurgle_explosion_05",
	loc_keys = {"loc_circumstance_nurgle_explosion_05_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(138,43,226)}瘟疫毒气{#reset()}：持续16~20秒，毒气对玩家8腐蚀每0.75s；毒气对敌人眼睛发绿光持续6秒，获得20%伤害抗性、移速+30%（连长、特感不加速，变种人加速）、质量X250%（更容易卡刀）\n{#color(255,0,0)}变异惧妖{#reset()}：除了boss、狗、自爆、牛、小僵尸、霰弹枪手外的敌人，有10%几率刷出脑袋上长角的类型，特感则是20%几率。以火杖之外的远程武器（包括飞刀捏头）命中敌人头部会造高额倍率的伤害（罐头也能轻易爆头击杀），对这种敌人以爆头造成击杀，会产生半径1米的爆炸效果，对敌人造成100点爆炸伤害，对玩家只有击飞效果不造成任何伤害\n{#color(0,255,0)}近战、爆炸、Dot、远程命中身体击杀不爆炸{#reset()}\n{#color(255,0,0)}纳垢狂潮{#reset()}：每次刷特感都有20%几率刷纳垢兽，CD90~600秒，并且会刷最多6个额外的瘟疫行尸尸潮" end},
{	id = "loc_circumstance_nurgle_explosion_06",
	loc_keys = {"loc_circumstance_nurgle_explosion_06_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "敌人数量非常多\n{#color(255,0,0)}浓雾{#reset()}，除了特感和boss之外的敌人视野降低30%\n{#color(255,0,0)}变异惧妖{#reset()}：除了boss、狗、自爆、牛、小僵尸、霰弹枪手外的敌人，有10%几率刷出脑袋上长角的类型，特感则是20%几率。以火杖之外的远程武器（包括飞刀捏头）命中敌人头部会造高额倍率的伤害（罐头也能轻易爆头击杀），对这种敌人以爆头造成击杀，会产生半径1米的爆炸效果，对敌人造成100点爆炸伤害，对玩家只有击飞效果不造成任何伤害\n{#color(0,255,0)}近战、爆炸、Dot、远程命中身体击杀不爆炸{#reset()}\n{#color(255,0,0)}纳垢狂潮{#reset()}：每次刷特感都有20%几率刷纳垢兽，CD90~600秒，并且会刷最多6个额外的瘟疫行尸尸潮" end},		
{	id = "loc_circumstance_nurgle_explosion_07",
	loc_keys = {"loc_circumstance_nurgle_explosion_07_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "根据苦艾特工的报告，敌人在任务区域的密集度降低了,但专家的部署数量所有提升。预计会遇到专家打击小队。\n{#color(255,0,0)}变异惧妖{#reset()}：除了boss、狗、自爆、牛、小僵尸、霰弹枪手外的敌人，有10%几率刷出脑袋上长角的类型，特感则是20%几率。以火杖之外的远程武器（包括飞刀捏头）命中敌人头部会造高额倍率的伤害（罐头也能轻易爆头击杀），对这种敌人以爆头造成击杀，会产生半径1米的爆炸效果，对敌人造成100点爆炸伤害，对玩家只有击飞效果不造成任何伤害\n{#color(0,255,0)}近战、爆炸、Dot、远程命中身体击杀不爆炸{#reset()}\n{#color(255,0,0)}纳垢狂潮{#reset()}：每次刷特感都有20%几率刷纳垢兽，CD90~600秒，并且会刷最多6个额外的瘟疫行尸尸潮" end},	
{	id = "loc_havoc_armored_infected",
	loc_keys = {"loc_havoc_armored_infected_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "瘟疫行尸与呻吟者替换为21团的防弹甲近战格斗兵\n5难度血量：625（作为对比瘟疫行尸375、呻吟者300）" end},	
{	id = "loc_havoc_enemies_corrupted", --疫病蔓延
	loc_keys = {"loc_havoc_enemies_corrupted_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "敌人发黄绿色光还飞虫子，死后形成一滩持续20秒的腐蚀粘液，站上面减速20%，每秒7腐蚀（无视韧性），滑铲每秒12.5" end},	
{	id = "loc_havoc_enemies_parasite_headshot",
	loc_keys = {"loc_havoc_enemies_parasite_headshot_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "敌人头部失去头盔保护并且护甲类型改为感染，受到远程攻击导致血量低于30%会立刻爆炸，爆炸半径6米，对敌人100点伤害，对玩家7.5点伤害（没韧性腐蚀3.25），敌人无视压制（不会抱头蹲下）、打击质量提升50%（穿怪数量降低）、移速加快25%" end},	
{	id = "loc_circumstance_toxic_gas_1", --瘟疫毒气
	loc_keys = {"loc_circumstance_toxic_gas_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(138,43,226)}瘟疫毒气{#reset()}" end},		
{	id = "loc_circumstance_toxic_gas", --瘟疫毒气
	loc_keys = {"loc_circumstance_toxic_gas_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "持续16~20秒，毒气对玩家8腐蚀每0.75s；毒气对敌人眼睛发绿光持续6秒，获得20%伤害抗性、移速+30%（连长、特感不加，牛加速）、质量X250%卡刀，{#color(0,255,0)}多治疗针{#reset()}（浩劫不刷）" end},	
{	id = "loc_circumstance_toxic_gas_cultist_grenadier_1", --瘟疫毒气（剧毒轰炸者）
	loc_keys = {"loc_circumstance_toxic_gas_cultist_grenadier_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(138,43,226)}瘟疫毒气{#reset()}（{#color(138,43,226)}额外毒雷哥{#reset()}）" end},		
{	id = "loc_circumstance_toxic_gas_cultist_grenadier", --瘟疫毒气（剧毒轰炸者）
	loc_keys = {"loc_circumstance_toxic_gas_cultist_grenadier_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "更多渣滓毒雷哥\n{#color(138,43,226)}瘟疫毒气{#reset()}：持续16~20秒，毒气对玩家8腐蚀每0.75s；毒气对敌人眼睛发绿光持续6秒，获得20%伤害抗性、移速+30%（连长、特感不加速，变种人加速）、质量X250%（更容易卡刀）" end},	
{	id = "loc_havoc_tougher_skin_1", --硬化皮肤	
	loc_keys = {"loc_havoc_tougher_skin_name"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "硬化皮肤（远程减伤）" end},
{	id = "loc_havoc_tougher_skin",--硬化皮肤	
	loc_keys = {"loc_havoc_tougher_skin_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "敌人发黄绿色光还流粘液，远程减伤：10%+1%X当前浩劫图的等级，不影响近战、Dot伤害" end},	
{	id = "loc_circumstance_toxic_gas_cultist grenadier",
	loc_keys = {"loc_circumstance_toxic_gas_cultist grenadier_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "更多的毒雷兵\n{#color(255,0,0)}瘟疫毒气{#reset()}：毒气持续16~20秒，敌人碰到毒气后眼睛会发绿光持续6秒，再次接触会刷新持续时间。获得20%伤害抗性，移速+30%（连长、特感不加速，变种人加速），质量X250%（更容易卡刀）" end},	
{	id = "loc_havoc_increased_difficulty",
	loc_keys = {"loc_havoc_increased_difficulty_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "狙击以外的远程敌人弹夹多50%，换弹快50%，根据关卡进度刷连长和双子，5%几率刷其他boss（CD600），玩家连续死2队友暂停刷怪的宽限期降低至15秒，破韧后80%减伤敌人200%散射的保护删除" end},	
{	id = "loc_havoc_highest_difficulty",
	loc_keys = {"loc_havoc_highest_difficulty_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return"狙击以外的远程敌人弹夹多50%，换弹快50%，根据关卡进度更快的刷连长和双子，10%几率刷其他BOSS（CD500），尸潮刷新率提升，尸潮前提示音乐从7s→3.5s，敌人踉跄阈值提升，玩家宽限期、破韧保护删除" end},	
{	id = "loc_havoc_thorny_armor_1",--花园蔓生
	loc_keys = {"loc_havoc_thorny_armor_name"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(227,207,87)}​花园蔓生{#reset()}" end},
{	id = "loc_havoc_thorny_armor",--花园蔓生
	loc_keys = {"loc_havoc_thorny_armor_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "敌人身体发出黄绿色的光，使用近战、远程、dot对敌人造成伤害时，每次都会反弹玩家3点腐蚀（金韧挡不住，饰品降低腐蚀），推搡踉跄不会造成腐蚀，推下悬崖、被油桶烧死不涨" end},
{	id = "loc_circumstance_nurgle_manifestation_1", --异端破环
	loc_keys = {"loc_circumstance_nurgle_manifestation_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(138,43,226)}​异端破环{#reset()}" end},	
{	id = "loc_circumstance_nurgle_manifestation", --异端破环
	loc_keys = {"loc_circumstance_nurgle_manifestation_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "敌人死亡后爆出毒气（未完成，毒气无效果）" end},	
{	id = "loc_havoc_common_minion_on_fire_1",
	loc_keys = {"loc_havoc_common_minion_on_fire_name"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(255,0,0)}蹒跚焚尸{#reset()}（献祭光环）" end},
{	id = "loc_havoc_common_minion_on_fire",
	loc_keys = {"loc_havoc_common_minion_on_fire_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "类似恶魔猎手的献祭，部分敌人会被火焰点燃，火焰只对半径1米内的玩家造成伤害，每0.33秒18伤害（韧性28），格挡无效" end},	
{	id = "loc_havoc_sticky_poxbursters_1", --鼠疫爆破者
	loc_keys = {"loc_havoc_sticky_poxbursters_name"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(138,43,226)}鼠疫爆破者{#reset()}" end},	
{	id = "loc_havoc_sticky_poxbursters", --鼠疫爆破者
	loc_keys = {"loc_havoc_sticky_poxbursters_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "每隔一段时间在玩家视野外区域（40米内）生成2~8个自爆人，自爆人除了正常50腐蚀+50伤害外，还会让玩家镜头污浊并且移速降低50%，持续10秒，debuff不叠加" end},	
{	id = "loc_circumstance_live_abhuman_01",
	loc_keys = {"loc_circumstance_live_abhuman_01_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(255,0,0)}蛮子动员兵{#reset()}：盾卫、粉碎、收割者刷新间隔为20秒，同时上限8个\n按照玩家的关卡进度，90~160米生成一个瘟疫欧格林，除了恶魔宿主和固定连长boss外，BOSS只刷瘟疫欧格林\n仅刷新血痂敌人" end},	
{	id = "loc_circumstance_live_abhuman_02",
	loc_keys = {"loc_circumstance_live_abhuman_02_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度狩猎场\n{#color(255,0,0)}蛮子动员兵{#reset()}：盾卫、粉碎、收割者刷新间隔为20秒，同时上限8个\n按照玩家的关卡进度，90~160米生成一个瘟疫欧格林，除了恶魔宿主和固定连长boss外，BOSS只刷瘟疫欧格林\n仅刷新血痂敌人" end},	
{	id = "loc_circumstance_live_abhuman_03",
	loc_keys = {"loc_circumstance_live_abhuman_03_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度\n{#color(255,0,0)}蛮子动员兵{#reset()}：盾卫、粉碎、收割者刷新间隔为20秒，同时上限8个\n按照玩家的关卡进度，90~160米生成一个瘟疫欧格林，除了恶魔宿主和固定连长boss外，BOSS只刷瘟疫欧格林\n仅刷新血痂敌人" end},	
{	id = "loc_circumstance_live_abhuman_04",
	loc_keys = {"loc_circumstance_live_abhuman_04_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度\n{#color(255,0,0)}停电{#reset()}，除了特感和boss之外的敌人视野降低50%，恶魔宿主和瘟疫行尸群刷新率增加最多6个\n{#color(255,0,0)}蛮子动员兵{#reset()}：盾卫、粉碎、收割者刷新间隔为20秒，同时上限8个\n按照玩家的关卡进度，90~160米生成一个瘟疫欧格林，除了恶魔宿主和固定连长boss外，BOSS只刷瘟疫欧格林\n仅刷新血痂敌人" end},
{	id = "loc_circumstance_live_abhuman_05",
	loc_keys = {"loc_circumstance_live_abhuman_05_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度\n{#color(138,43,226)}瘟疫毒气{#reset()}：持续16~20秒，毒气对玩家8腐蚀每0.75s；毒气对敌人眼睛发绿光持续6秒，获得20%伤害抗性、移速+30%（连长、特感不加速，变种人加速）、质量X250%（更容易卡刀）\n{#color(255,0,0)}蛮子动员兵{#reset()}：盾卫、粉碎、收割者刷新间隔为20秒，同时上限8个\n按照玩家的关卡进度，90~160米生成一个瘟疫欧格林，除了恶魔宿主和固定连长boss外，BOSS只刷瘟疫欧格林\n仅刷新血痂敌人" end},	
{	id = "loc_circumstance_live_abhuman_06",
	loc_keys = {"loc_circumstance_live_abhuman_06_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度\n{#color(255,0,0)}浓雾{#reset()}，除了特感和boss之外的敌人视野降低30%\n{#color(255,0,0)}蛮子动员兵{#reset()}：盾卫、粉碎、收割者刷新间隔为20秒，同时上限8个\n按照玩家的关卡进度，90~160米生成一个瘟疫欧格林，除了恶魔宿主和固定连长boss外，BOSS只刷瘟疫欧格林\n仅刷新血痂敌人" end},
{	id = "loc_circumstance_live_abhuman_07",
	loc_keys = {"loc_circumstance_live_abhuman_07_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度突击队\n{#color(255,0,0)}蛮子动员兵{#reset()}：盾卫、粉碎、收割者刷新间隔为20秒，同时上限8个\n按照玩家的关卡进度，90~160米生成一个瘟疫欧格林，除了恶魔宿主和固定连长boss外，BOSS只刷瘟疫欧格林\n仅刷新血痂敌人" end},
{	id = "loc_havoc_chaos_ritual",-- 骇人听闻的仪式
	loc_keys = {"loc_havoc_chaos_ritual_desc"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "仪式由8个祭司（2500血、无甲）持续召唤，每杀一个减12.5%召唤速度。靠近30米开始缓慢召唤，15米内、对祭祀造成5%伤害会加速" end},
{	id = "loc_havoc_encroaching_garden_1",-- 瘟疫袭来
	loc_keys = {"loc_havoc_encroaching_garden_name"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(138,43,226)}瘟疫袭来{#reset()}（治疗光环）" end},
{	id = "loc_havoc_encroaching_garden",-- 瘟疫袭来
	loc_keys = {"loc_havoc_encroaching_garden_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "紫色治疗光环半径5米，持续2秒，只能治疗非紫光敌人，不能互奶和奶自己，每秒治疗无甲1200、感染1000、防弹狂人950、不屈1100、硬壳800每秒，踉跄抗性+300%" end},
{	id = "loc_havoc_mutator_enraged_1",
	loc_keys = {"loc_havoc_mutator_enraged_name"}, -- 最后的钟声
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(220,20,60)}最后的钟声{#reset()}" end},
{	id = "loc_havoc_mutator_enraged",
	loc_keys = {"loc_havoc_mutator_enraged_description"}, -- 最后的钟声
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "敌人血量低于50%，体型增大20%并发出红光，近战攻速+40%、移速+25%、免疫压制、质量+50%、踉跄时间—90%（精英、连长100%，恶魔宿主10%）" end},
{	id = "loc_havoc_bolstering_enemies_1", --蛮横敌军
	loc_keys = {"loc_havoc_bolstering_enemies_name"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(255,153,18)}​蛮横敌军{#reset()}" end},	
{	id = "loc_havoc_bolstering_enemies", --蛮横敌军
	loc_keys = {"loc_havoc_bolstering_enemies_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "橙光敌人死亡后半径4米内敌人叠加一层强化buff，上限5层，每层体型+2%，每层减伤：杂鱼10%、精英5%、专家6%、连长2%、怪兽3%" end},	
{	id = "loc_havoc_stimmed_minions", --污染兴奋剂
	loc_keys = {"loc_havoc_stimmed_minions_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "效果持续到死，不怕踉跄、难穿透；{#color(52,129,184)}蓝针{#reset()}无甲、感染、防弹、狂人、不屈60%，硬壳55%减伤，dot视为硬壳；{#color(37,231,18)}绿针{#reset()}100秒内受伤单次回血100%，dot伤降低50%；{#color(231,37,18)}红针{#reset()}近战攻速+40%；{#color(247,186,11)}黄针{#reset()}近远攻速+30%，弹夹+400%，35%减伤，弱点受到300%伤害" end},
{	id = "loc_circumstance_communication_hack_01", --腐化电波
	loc_keys = {"loc_circumstance_communication_hack_01_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(255,0,0)}腐化电波{#reset()}，地图上游荡着血痂无线电操作员，2000血，头与大腿无甲，其他防弹，视野15米，远程射机枪与血痂炮手一样，大吼召唤1个网子、2个狙击、4个枪兵，冷却未知" end},	

{	id = "loc_circumstance_communication_hack_02", --高强度狩猎场腐化电波
	loc_keys = {"loc_circumstance_communication_hack_02_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度狩猎场\n{#color(255,0,0)}腐化电波{#reset()}，地图上游荡着血痂无线电操作员，2000血，头与大腿无甲，其他防弹，视野15米，远程射机枪与血痂炮手一样，大吼召唤1个网子、2个狙击、4个枪兵，冷却未知" end},	

{	id = "loc_circumstance_communication_hack_03", --高强度腐化电波
	loc_keys = {"loc_circumstance_communication_hack_03_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度\n{#color(255,0,0)}腐化电波{#reset()}，地图上游荡着血痂无线电操作员，2000血，头与大腿无甲，其他防弹，视野15米，远程射机枪与血痂炮手一样，大吼召唤1个网子、2个狙击、4个枪兵，冷却未知" end},	

{	id = "loc_circumstance_communication_hack_04", --高强度停电腐化电波
	loc_keys = {"loc_circumstance_communication_hack_04_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度\n{#color(255,0,0)}停电{#reset()}，除了特感和boss之外的敌人视野降低50%，恶魔宿主和瘟疫行尸群刷新率增加最多6个\n{#color(255,0,0)}腐化电波{#reset()}，地图上游荡着血痂无线电操作员，2000血，头与大腿无甲，其他防弹，视野15米，远程射机枪与血痂炮手一样，大吼召唤1个网子、2个狙击、4个枪兵，冷却未知" end},	

{	id = "loc_circumstance_communication_hack_05", --高强度毒气腐化电波
	loc_keys = {"loc_circumstance_communication_hack_05_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度\n{#color(138,43,226)}瘟疫毒气{#reset()}：持续16~20秒，毒气对玩家8腐蚀每0.75s；毒气对敌人眼睛发绿光持续6秒，获得20%伤害抗性、移速+30%（连长、特感不加速，变种人加速）、质量X250%（更容易卡刀）\n{#color(255,0,0)}腐化电波{#reset()}，地图上游荡着血痂无线电操作员，2000血，头与大腿无甲，其他防弹，视野15米，远程射机枪与血痂炮手一样，大吼召唤1个网子、2个狙击、4个枪兵，冷却未知" end},

{	id = "loc_circumstance_communication_hack_06", --高强度通风净化腐化电波
	loc_keys = {"loc_circumstance_communication_hack_06_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度\n{#color(255,0,0)}浓雾{#reset()}，除了特感和boss之外的敌人视野降低30%\n{#color(255,0,0)}腐化电波{#reset()}，地图上游荡着血痂无线电操作员，2000血，头与大腿无甲，其他防弹，视野15米，远程射机枪与血痂炮手一样，大吼召唤1个网子、2个狙击、4个枪兵，冷却未知" end},

{	id = "loc_circumstance_communication_hack_07", --高强度腐化电波加高强度突击部队挑战
	loc_keys = {"loc_circumstance_communication_hack_07_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度突击部队挑战，更多专家\n{#color(255,0,0)}腐化电波{#reset()}，地图上游荡着血痂无线电操作员，2000血，头与大腿无甲，其他防弹，视野15米，远程射机枪与血痂炮手一样，大吼召唤1个网子、2个狙击、4个枪兵，冷却未知" end},
{	id = "loc_circumstance_skulls_event_01_02", --高强度黑暗仪式（狙击手、铁手套）
	loc_keys = {"loc_circumstance_skulls_event_01_02_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度狩猎场\n摧毁地图上散落的颅骨，每个给1点，击杀敌人也有几率掉落1个颅骨。摧毁柱子、击杀刷出的BOSS都可以获得200点（特定BOSS不包括连长、恶魔宿主）。柱子有治疗光环能治疗附近的敌人，半径5米，每2秒刷新一次持续2秒的治疗，每秒治疗1200血不叠加" end},
{	id = "loc_circumstance_skulls_event_01_03", --高强度黑暗仪式（狩猎场）
	loc_keys = {"loc_circumstance_skulls_event_01_03_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度\n摧毁地图上散落的颅骨，每个给1点，击杀敌人也有几率掉落1个颅骨。摧毁柱子、击杀刷出的BOSS都可以获得200点（特定BOSS不包括连长、恶魔宿主）。柱子有治疗光环能治疗附近的敌人，半径5米，每2秒刷新一次持续2秒的治疗，每秒治疗1200血不叠加" end},
{	id = "loc_circumstance_skulls_event_01_04_01", --高强度黑暗仪式（通风净化——BUG实际上是停电）
	loc_keys = {"loc_circumstance_skulls_event_01_04_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度黑暗仪式（供电中断）" end},
{	id = "loc_circumstance_skulls_event_01_04", --高强度黑暗仪式（通风净化）
	loc_keys = {"loc_circumstance_skulls_event_01_04_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度（官方把停电写成了通风净化）\n{#color(255,0,0)}停电{#reset()}，除了特感和boss之外的敌人视野降低50%，恶魔宿主和瘟疫行尸群刷新率增加最多6个\n摧毁地图上散落的颅骨，每个给1点，击杀敌人也有几率掉落1个颅骨。摧毁柱子、击杀刷出的BOSS都可以获得200点（特定BOSS不包括连长、恶魔宿主）。柱子有治疗光环能治疗附近的敌人，半径5米，每2秒刷新一次持续2秒的治疗，每秒治疗1200血不叠加" end},
{	id = "loc_circumstance_skulls_event_01_05", --高强度黑暗仪式（瘟疫毒气）
	loc_keys = {"loc_circumstance_skulls_event_01_05_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度\n{#color(138,43,226)}瘟疫毒气{#reset()}：持续16~20秒，毒气对玩家8腐蚀每0.75s；毒气对敌人眼睛发绿光持续6秒，获得20%伤害抗性、移速+30%（连长、特感不加速，变种人加速）、质量X250%（更容易卡刀）\n摧毁地图上散落的颅骨，每个给1点，击杀敌人也有几率掉落1个颅骨。摧毁柱子、击杀刷出的BOSS都可以获得200点（特定BOSS不包括连长、恶魔宿主）。柱子有治疗光环能治疗附近的敌人，半径5米，每2秒刷新一次持续2秒的治疗，每秒治疗1200血不叠加" end},
{	id = "loc_circumstance_skulls_event_01_06_01", --高强度黑暗仪式（狙击手、铁手套——BUG实际上是浓雾）
	loc_keys = {"loc_circumstance_skulls_event_01_06_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度黑暗仪式（狙击手通风净化）" end},
{	id = "loc_circumstance_skulls_event_01_06", --高强度黑暗仪式（狙击手、铁手套）
	loc_keys = {"loc_circumstance_skulls_event_01_06_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度狙击手（官方把浓雾写成了铁手套）\n{#color(255,0,0)}浓雾{#reset()}，除了特感和boss之外的敌人视野降低30%\n摧毁地图上散落的颅骨，每个给1点，击杀敌人也有几率掉落1个颅骨。摧毁柱子、击杀刷出的BOSS都可以获得200点（特定BOSS不包括连长、恶魔宿主）。柱子有治疗光环能治疗附近的敌人，半径5米，每2秒刷新一次持续2秒的治疗，每秒治疗1200血不叠加" end},
{	id = "loc_circumstance_skulls_event_01_07", --高强度黑暗仪式（突击部队挑战）
	loc_keys = {"loc_circumstance_skulls_event_01_07_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度突击部队挑战\n摧毁地图上散落的颅骨，每个给1点，击杀敌人也有几率掉落1个颅骨。摧毁柱子、击杀刷出的BOSS都可以获得200点（特定BOSS不包括连长、恶魔宿主）。柱子有治疗光环能治疗附近的敌人，半径5米，每2秒刷新一次持续2秒的治疗，每秒治疗1200血不叠加" end},
{	id = "loc_circumstance_ember", --烈焰地狱
	loc_keys = {"loc_circumstance_ember_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(255,0,0)}烈焰地狱{#reset()}，停电，燃起大火作为光源，除了特感和boss之外的敌人视野降低50%，更多游荡的血痂渣滓喷火兵，更多血痂火雷兵" end},
{	id = "loc_circumstance_ember_hunting_grounds", --烈焰地狱+猎群
	loc_keys = {"loc_circumstance_ember_hunting_grounds_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "狩猎场\n{#color(255,0,0)}烈焰地狱{#reset()}，停电，燃起大火作为光源，除了特感和boss之外的敌人视野降低50%，更多游荡的血痂渣滓喷火兵，更多血痂火雷兵" end},
{	id = "loc_circumstance_ember_waves_of_specials", --烈焰地狱+突击部队
	loc_keys = {"loc_circumstance_ember_waves_of_specials_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "突击部队\n{#color(255,0,0)}烈焰地狱{#reset()}，停电，燃起大火作为光源，除了特感和boss之外的敌人视野降低50%，更多游荡的血痂渣滓喷火兵，更多血痂火雷兵" end},

{	id = "loc_havoc_rotten_armor", --腐化装甲浩劫
	loc_keys = {"loc_havoc_rotten_armor_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(138,43,226)}腐化装甲{#reset()}：仅刷血痂类敌人。血痂狂战、重锤、粉碎者被黄绿色毒气缠绕，获得75%的近战与远程直击伤害抗性（血量低于75%后变为50%，低于50%后变为25%，低于25%回归正常），移速降低15%，亡语为持续6秒的{#color(138,43,226)}瘟疫毒气{#reset()}，每0.75s造成8腐蚀" end},
{	id = "loc_circumstance_live_rotten_armor", --腐化装甲
	loc_keys = {"loc_circumstance_live_rotten_armor_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(138,43,226)}腐化装甲{#reset()}：仅刷新血痂敌人，增加血痂刷新率。血痂狂战、重锤、粉碎者身上出现黄绿色毒气特效，获得75%的近战与远程直击伤害抗性（血量低于75%后变为50%，低于50%后变为25%，低于25%回归正常），但是移速降低15%，该敌人死亡时爆出持续6秒的{#color(138,43,226)}瘟疫毒气{#reset()}，BUG不生效：每0.75s造成8腐蚀，并让瘟疫行尸进入狂暴状态" end},
{	id = "loc_circumstance_live_rotten_armor_darkness", --腐化装甲+停电
	loc_keys = {"loc_circumstance_live_rotten_armor_darkness_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(255,0,0)}停电{#reset()}，除了特感和boss之外的敌人视野降低50%，恶魔宿主和瘟疫行尸群刷新率增加最多6个\n{#color(138,43,226)}腐化装甲{#reset()}：仅刷新血痂敌人，增加血痂刷新率。血痂狂战、重锤、粉碎者身上出现黄绿色毒气特效，获得75%的近战与远程直击伤害抗性（血量低于75%后变为50%，低于50%后变为25%，低于25%回归正常），但是移速降低15%，该敌人死亡时爆出持续6秒的{#color(138,43,226)}瘟疫毒气{#reset()}，BUG不生效：每0.75s造成8腐蚀，并让瘟疫行尸进入狂暴状态" end},
{	id = "loc_circumstance_live_rotten_armor_hunt_grou", --腐化装甲+狩猎场
	loc_keys = {"loc_circumstance_live_rotten_armor_hunt_grou_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "狩猎场\n{#color(138,43,226)}腐化装甲{#reset()}：仅刷新血痂敌人，增加血痂刷新率。血痂狂战、重锤、粉碎者身上出现黄绿色毒气特效，获得75%的近战与远程直击伤害抗性（血量低于75%后变为50%，低于50%后变为25%，低于25%回归正常），但是移速降低15%，该敌人死亡时爆出持续6秒的{#color(138,43,226)}瘟疫毒气{#reset()}，BUG不生效：每0.75s造成8腐蚀，并让瘟疫行尸进入狂暴状态" end},
{	id = "loc_circumstance_live_rotten_armor_waves_spec", --腐化装甲+突击部队挑战
	loc_keys = {"loc_circumstance_live_rotten_armor_waves_spec_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "突击部队挑战\n{#color(138,43,226)}腐化装甲{#reset()}：仅刷新血痂敌人，增加血痂刷新率。血痂狂战、重锤、粉碎者身上出现黄绿色毒气特效，获得75%的近战与远程直击伤害抗性（血量低于75%后变为50%，低于50%后变为25%，低于25%回归正常），但是移速降低15%，该敌人死亡时爆出持续6秒的{#color(138,43,226)}瘟疫毒气{#reset()}，BUG不生效：每0.75s造成8腐蚀，并让瘟疫行尸进入狂暴状态" end},
{	id = "loc_circumstance_live_rotten_armor_ventilation", --腐化装甲+浓雾
	loc_keys = {"loc_circumstance_live_rotten_armor_ventilation_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(255,0,0)}浓雾{#reset()}，除了特感和boss之外的敌人视野降低30%\n{#color(138,43,226)}腐化装甲{#reset()}：仅刷新血痂敌人，增加血痂刷新率。血痂狂战、重锤、粉碎者身上出现黄绿色毒气特效，获得75%的近战与远程直击伤害抗性（血量低于75%后变为50%，低于50%后变为25%，低于25%回归正常），但是移速降低15%，该敌人死亡时爆出持续6秒的{#color(138,43,226)}瘟疫毒气{#reset()}，BUG不生效：每0.75s造成8腐蚀，并让瘟疫行尸进入狂暴状态" end},
{	id = "loc_circumstance_live_rotten_armor_gas_title_1",
	loc_keys = {"loc_circumstance_live_rotten_armor_gas_title"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(138,43,226)}腐化装甲{#reset()}+毒气{#color(0,255,0)}多治疗针{#reset()}" end},
{	id = "loc_circumstance_live_rotten_armor_gas", --腐化装甲+毒气
	loc_keys = {"loc_circumstance_live_rotten_armor_gas_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(138,43,226)}瘟疫毒气{#reset()}：持续16~20秒，毒气对玩家8腐蚀每0.75s；毒气对敌人眼睛发绿光持续6秒，获得20%伤害抗性、移速+30%（连长、特感不加速，变种人加速）、质量X250%（更容易卡刀）\n{#color(138,43,226)}腐化装甲{#reset()}：仅刷新血痂敌人，增加血痂刷新率。血痂狂战、重锤、粉碎者身上出现黄绿色毒气特效，获得75%的近战与远程直击伤害抗性（血量低于75%后变为50%，低于50%后变为25%，低于25%回归正常），但是移速降低15%，该敌人死亡时爆出持续6秒的{#color(138,43,226)}瘟疫毒气{#reset()}，BUG不生效：每0.75s造成8腐蚀，并让瘟疫行尸进入狂暴状态" end},
{	id = "loc_circumstance_live_rotten_armor_more_res", --腐化装甲+高强度
	loc_keys = {"loc_circumstance_live_rotten_armor_more_res_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度\n{#color(138,43,226)}腐化装甲{#reset()}：仅刷新血痂敌人，增加血痂刷新率。血痂狂战、重锤、粉碎者身上出现黄绿色毒气特效，获得75%的近战与远程直击伤害抗性（血量低于75%后变为50%，低于50%后变为25%，低于25%回归正常），但是移速降低15%，该敌人死亡时爆出持续6秒的{#color(138,43,226)}瘟疫毒气{#reset()}，BUG不生效：每0.75s造成8腐蚀，并让瘟疫行尸进入狂暴状态" end},
{	id = "loc_circumstance_barrel_grounds", --纷乱爆燃
	loc_keys = {"loc_circumstance_barrel_grounds_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "所有敌人动作的击退力提升50%（包括推搡踹人踩地板爆炸等），地图中所有油桶替换为爆桶（击飞），血痂渣滓霰弹枪手、毒雷火雷哥、自爆人、爆桶的刷新率提升，血痂渣滓霰弹枪手死亡时掉落一个手榴弹2秒后爆炸，中心点造成76韧性伤害（没韧性扣20血）与强力击飞效果，有10%~20几率刷新出没有头部护甲的敌人" end},
{	id = "loc_circumstance_barrel_gas_grounds", --纷乱爆燃+毒气
	loc_keys = {"loc_circumstance_barrel_grounds_gas_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(138,43,226)}瘟疫毒气{#reset()}：持续16~20秒，毒气对玩家8腐蚀每0.75s；毒气对敌人眼睛发绿光持续6秒，获得20%伤害抗性、移速+30%（连长、特感不加速，变种人加速）、质量X250%（更容易卡刀）\n所有敌人动作的击退力提升50%（包括推搡踹人踩地板爆炸等），地图中所有油桶替换为爆桶（击飞），血痂渣滓霰弹枪手、毒雷火雷哥、自爆人、爆桶的刷新率提升，血痂渣滓霰弹枪手死亡时掉落一个手榴弹2秒后爆炸，中心点造成76韧性伤害（没韧性扣20血）与强力击飞效果，有10%~20几率刷新出没有头部护甲的敌人" end},
{	id = "loc_circumstance_barrel_hunt_grounds", --纷乱爆燃+狩猎场
	loc_keys = {"loc_circumstance_barrel_grounds_hunt_grou_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "狩猎场\n所有敌人动作的击退力提升50%（包括推搡踹人踩地板爆炸等），地图中所有油桶替换为爆桶（击飞），血痂渣滓霰弹枪手、毒雷火雷哥、自爆人、爆桶的刷新率提升，血痂渣滓霰弹枪手死亡时掉落一个手榴弹2秒后爆炸，中心点造成76韧性伤害（没韧性扣20血）与强力击飞效果，有10%~20几率刷新出没有头部护甲的敌人" end},
{	id = "loc_circumstance_barrel_more_grounds", --纷乱爆燃+高强度
	loc_keys = {"loc_circumstance_barrel_more_grounds_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度\n所有敌人动作的击退力提升50%（包括推搡踹人踩地板爆炸等），地图中所有油桶替换为爆桶（击飞），血痂渣滓霰弹枪手、毒雷火雷哥、自爆人、爆桶的刷新率提升，血痂渣滓霰弹枪手死亡时掉落一个手榴弹2秒后爆炸，中心点造成76韧性伤害（没韧性扣20血）与强力击飞效果，有10%~20几率刷新出没有头部护甲的敌人" end},
{	id = "loc_circumstance_barrel_grounds_waves_spec", --纷乱爆燃+高强度突击部队挑战
	loc_keys = {"loc_circumstance_barrel_grounds_waves_spec_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度突击部队挑战\n所有敌人动作的击退力提升50%（包括推搡踹人踩地板爆炸等），地图中所有油桶替换为爆桶（击飞），血痂渣滓霰弹枪手、毒雷火雷哥、自爆人、爆桶的刷新率提升，血痂渣滓霰弹枪手死亡时掉落一个手榴弹2秒后爆炸，中心点造成76韧性伤害（没韧性扣20血）与强力击飞效果，有10%~20几率刷新出没有头部护甲的敌人" end},
{	id = "loc_circumstance_barrel_more_grounds_darkness", --纷乱爆燃+停电
	loc_keys = {"loc_circumstance_barrel_grounds_darkness_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(255,0,0)}停电{#reset()}，除了特感和boss之外的敌人视野降低50%，恶魔宿主和瘟疫行尸群刷新率增加最多6个\n所有敌人动作的击退力提升50%（包括推搡踹人踩地板爆炸等），地图中所有油桶替换为爆桶（击飞），血痂渣滓霰弹枪手、毒雷火雷哥、自爆人、爆桶的刷新率提升，血痂渣滓霰弹枪手死亡时掉落一个手榴弹2秒后爆炸，中心点造成76韧性伤害（没韧性扣20血）与强力击飞效果，有10%~20几率刷新出没有头部护甲的敌人" end},
{	id = "loc_circumstance_barrel_more_grounds_ventilation", --纷乱爆燃+浓雾
	loc_keys = {"loc_circumstance_barrel_grounds_ventilation_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(255,0,0)}浓雾{#reset()}，除了特感和boss之外的敌人视野降低30%\n所有敌人动作的击退力提升50%（包括推搡踹人踩地板爆炸等），地图中所有油桶替换为爆桶（击飞），血痂渣滓霰弹枪手、毒雷火雷哥、自爆人、爆桶的刷新率提升，血痂渣滓霰弹枪手死亡时掉落一个手榴弹2秒后爆炸，中心点造成76韧性伤害（没韧性扣20血）与强力击飞效果，有10%~20几率刷新出没有头部护甲的敌人" end},

{	id = "loc_circumstance_plasma_smugglers_default", --劣势火力
	loc_keys = {"loc_circumstance_plasma_smugglers_default_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "仅血痂敌人、血痂炮手替换为等离子炮手、刷新等离子炮手小队、刷新血痂连长敌人（附带4~6个等离子炮手）" end},
{	id = "loc_circumstance_plasma_smugglers_toxic_gas", --劣势火力+毒气
	loc_keys = {"loc_circumstance_plasma_smugglers_toxic_gas_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(138,43,226)}瘟疫毒气{#reset()}：持续16~20秒，毒气对玩家8腐蚀每0.75s；毒气对敌人眼睛发绿光持续6秒，获得20%伤害抗性、移速+30%（连长、特感不加速，变种人加速）、质量X250%（更容易卡刀）\n仅血痂敌人、血痂炮手替换为等离子炮手、刷新等离子炮手小队、刷新血痂连长敌人（附带4~6个等离子炮手）" end},
{	id = "loc_circumstance_plasma_smugglers_hunting_grounds", --劣势火力+狩猎场
	loc_keys = {"loc_circumstance_plasma_smugglers_hunting_grounds_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "狩猎场\n仅血痂敌人、血痂炮手替换为等离子炮手、刷新等离子炮手小队、刷新血痂连长敌人（附带4~6个等离子炮手）" end},
{	id = "loc_circumstance_plasma_smugglers_waves_of_specials", --劣势火力+高强度突击部队挑战
	loc_keys = {"loc_circumstance_plasma_smugglers_waves_of_specials_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度突击部队挑战\n仅血痂敌人、血痂炮手替换为等离子炮手、刷新等离子炮手小队、刷新血痂连长敌人（附带4~6个等离子炮手）" end},
{	id = "loc_circumstance_plasma_smugglers_darkness", --劣势火力+停电
	loc_keys = {"loc_circumstance_plasma_smugglers_darkness_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(255,0,0)}停电{#reset()}，除了特感和boss之外的敌人视野降低50%，恶魔宿主和瘟疫行尸群刷新率增加最多6个\n仅血痂敌人、血痂炮手替换为等离子炮手、刷新等离子炮手小队、刷新血痂连长敌人（附带4~6个等离子炮手）" end},
{	id = "loc_circumstance_plasma_smugglers_ventilation", --劣势火力+浓雾
	loc_keys = {"loc_circumstance_plasma_smugglers_ventilation_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(255,0,0)}浓雾{#reset()}，除了特感和boss之外的敌人视野降低30%\n仅血痂敌人、血痂炮手替换为等离子炮手、刷新等离子炮手小队、刷新血痂连长敌人（附带4~6个等离子炮手）" end},

{	id = "loc_circumstance_stolen_rations_core_default", --失窃口粮
	loc_keys = {"loc_circumstance_stolen_rations_core_default_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(255,0,0)}失窃口粮{#reset()}，敌人死亡5%掉1个，欧格林和专家20%掉1个，BOSS掉2个\n回收：50个刷盾卫、100刷瘟疫欧格林、350刷俩瘟疫欧格林\n摧毁：50个刷血痂格斗兵、100刷连长、350刷俩连长\n全服任务完成回收路线：玩家+25%攻速、+25%加快换弹、+25%闪避速度、+30%闪避距离、+2体力\n全服任务完成摧毁路线：玩家双倍弹药，远程武器无限穿透" end},
{	id = "loc_circumstance_stolen_rations_core_increased_resistance", --高强度失窃口粮
	loc_keys = {"loc_circumstance_stolen_rations_core_increased_resistance_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度\n{#color(255,0,0)}失窃口粮{#reset()}，敌人死亡5%掉1个，欧格林和专家20%掉1个，BOSS掉2个\n回收：50个刷盾卫、100刷瘟疫欧格林、350刷俩瘟疫欧格林\n摧毁：50个刷血痂格斗兵、100刷连长、350刷俩连长\n全服任务完成回收路线：玩家+25%攻速、+25%加快换弹、+25%闪避速度、+30%闪避距离、+2体力\n全服任务完成摧毁路线：玩家双倍弹药，远程武器无限穿透" end},	
{	id = "loc_circumstance_stolen_rations_core_hunting_grounds", --狩猎场失窃口粮
	loc_keys = {"loc_circumstance_stolen_rations_core_hunting_grounds_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "狩猎场\n{#color(255,0,0)}失窃口粮{#reset()}，敌人死亡5%掉1个，欧格林和专家20%掉1个，BOSS掉2个\n回收：50个刷盾卫、100刷瘟疫欧格林、350刷罐头收割盾卫+俩瘟疫欧格林\n摧毁：50个刷血痂格斗兵、100刷连长、350刷俩连长\n全服任务完成回收路线：玩家+25%攻速、+25%加快换弹、+25%闪避速度、+30%闪避距离、+2体力\n全服任务完成摧毁路线：玩家双倍弹药，远程武器无限穿透" end},	
{	id = "loc_circumstance_darkness_hunting grounds", --供电中断失窃口粮
	loc_keys = {"loc_circumstance_darkness_hunting grounds_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(255,0,0)}停电{#reset()}，除了特感和boss之外的敌人视野降低50%，恶魔宿主和瘟疫行尸群刷新率增加最多6个\n{#color(255,0,0)}失窃口粮{#reset()}，敌人死亡5%掉1个，欧格林和专家20%掉1个，BOSS掉2个\n回收：50个刷盾卫、100刷瘟疫欧格林、350刷罐头收割盾卫+俩瘟疫欧格林\n摧毁：50个刷血痂格斗兵、100刷连长、350刷俩连长\n全服任务完成回收路线：玩家+25%攻速、+25%加快换弹、+25%闪避速度、+30%闪避距离、+2体力\n全服任务完成摧毁路线：玩家双倍弹药，远程武器无限穿透" end},	
{	id = "loc_circumstance_stolen_rations_recover_default", --愤怒欧格林失窃口粮
	loc_keys = {"loc_circumstance_stolen_rations_recover_default_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{#color(255,0,0)}失窃口粮{#reset()}，敌人死亡5%掉1个，欧格林和专家20%掉1个，BOSS掉2个\n回收：50个刷盾卫、100刷瘟疫欧格林、350刷罐头收割盾卫+俩瘟疫欧格林\n摧毁：50个刷血痂格斗兵、100刷连长、350刷俩连长\n全服任务完成回收路线：玩家+25%攻速、+25%加快换弹、+25%闪避速度、+30%闪避距离、+2体力\n全服任务完成摧毁路线：玩家双倍弹药，远程武器无限穿透" end},
{	id = "loc_circumstance_stolen_rations_recover_hunting_grounds", --狩猎场愤怒欧格林失窃口粮
	loc_keys = {"loc_circumstance_stolen_rations_recover_hunting_grounds_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "狩猎场\n{#color(255,0,0)}失窃口粮{#reset()}，敌人死亡5%掉1个，欧格林和专家20%掉1个，BOSS掉2个\n回收：50个刷盾卫、100刷瘟疫欧格林、350刷罐头收割盾卫+俩瘟疫欧格林\n摧毁：50个刷血痂格斗兵、100刷连长、350刷俩连长\n全服任务完成回收路线：玩家+25%攻速、+25%加快换弹、+25%闪避速度、+30%闪避距离、+2体力\n全服任务完成摧毁路线：玩家双倍弹药，远程武器无限穿透" end},
{	id = "loc_circumstance_stolen_rations_recover_increased_resistance", --高强度愤怒欧格林失窃口粮
	loc_keys = {"loc_circumstance_stolen_rations_recover_increased_resistance_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度\n{#color(255,0,0)}失窃口粮{#reset()}，敌人死亡5%掉1个，欧格林和专家20%掉1个，BOSS掉2个\n回收：50个刷盾卫、100刷瘟疫欧格林、350刷罐头收割盾卫+俩瘟疫欧格林\n摧毁：50个刷血痂格斗兵、100刷连长、350刷俩连长\n全服任务完成回收路线：玩家+25%攻速、+25%加快换弹、+25%闪避速度、+30%闪避距离、+2体力\n全服任务完成摧毁路线：玩家双倍弹药，远程武器无限穿透" end},
{	id = "loc_circumstance_saints_core_default_description", --高强度突击部队挑战愤怒欧格林失窃口粮
	loc_keys = {"loc_circumstance_stolen_rations_recover_waves_of_specials_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高强度突击部队挑战\n{#color(255,0,0)}失窃口粮{#reset()}，敌人死亡5%掉1个，欧格林和专家20%掉1个，BOSS掉2个\n回收：50个刷盾卫、100刷瘟疫欧格林、350刷罐头收割盾卫+俩瘟疫欧格林\n摧毁：50个刷血痂格斗兵、100刷连长、350刷俩连长\n全服任务完成回收路线：玩家+25%攻速、+25%加快换弹、+25%闪避速度、+30%闪避距离、+2体力\n全服任务完成摧毁路线：玩家双倍弹药，远程武器无限穿透" end},
{	id = "loc_circumstance_saints_core_default", --赎罪
	loc_keys = {"loc_circumstance_saints_core_default_description"},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "主路径与支线会大量刷新圣人遗物，拾取增加信仰，小型+1、中型+5、大型+10。地图固定位置会刷新总共3个圣人神龛，击杀守卫的4名邪教仪式师和25个瘟疫行尸后与其互动获得点数（10~30），互动后刷新瘟疫行尸+自爆瘟疫行尸+随机BOSS，完成关卡后根据表现（拾取数量、神龛数量）推进对应圣人进度。靠近神龛获得buff，离开有惩罚，另外哪个圣人进度高就启用哪个BUFF，上限30层\n红圣buff：攻速、燃烧伤害、燃烧持续时间、韧性上限、近战劈裂无限\n蓝圣buff：攻速、电击伤害、弹药消耗降低、韧性上限\n神龛buff：热忱信仰，近战远程伤害+100%、韧性上限+15%、攻速+25%、换弹+15%、闪避距离+20%、闪避速度+10%、耐力上限+100%\n远离神龛debuff：懦夫之诅咒，每0.33秒受到1腐化伤害持续到死\n复活后的前5秒粒子特效" end},
--{	id = "loc_input_legend_text_template",
--	loc_keys = {"loc_input_legend_text_template"},
--	locales = {"zh-cn",},
--	handle_func = function(locale, value)
--	return "使用WSAD来控制小球移动，让小球保持在画面中间，不要碰到边界的墙壁" end},

-- ____________________________________________________Сложность заданий
{	id = "contracts_melk_compl0_ext_ru",
	loc_keys = {"loc_contracts_contract_complexity_easy",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "低难度" end},
{	id = "contracts_melk_compl1_ext_ru",
	loc_keys = {"loc_contracts_contract_complexity_medium",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "平均难度" end},
{	id = "contracts_melk_compl2_ext_ru",
	loc_keys = {"loc_contracts_contract_complexity_hard",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "高难度" end},
}

function mod.on_enabled()
	if WTL then
		WTL.reload_templates()
	end
end

function mod.on_disabled()
	if WTL then
		WTL.reload_templates()
	end
end

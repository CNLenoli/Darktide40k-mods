local mod = get_mod("ENLocalizationFIXTraits")
local WTL = get_mod("WhatTheLocalization")
local InputUtils = require("scripts/managers/input/input_utils")

--[[ Thanks to Ovenproof! Moving the Use button.
	--self._widgets_by_name.equip_button.offset[1] = -622 ]]
-- mod:hook_safe(CLASS.InventoryWeaponsView, "on_enter", function (self)
	-- self._widgets_by_name.equip_button.offset = {-622,20,0}
-- end)

--[[ Thanks to Fracticality!
local InputUtils = require("scripts/managers/input/input_utils")
local color_name = mod:get("damage_text_colour")
local color = Color[color_name](255, true)
local damage_text = InputUtils.apply_color_to_input_text("Damage", color) ]]

-- CRIT CHANCE/HIT/DAMAGE
local crit_color = Color[mod:get("crit_text_colour")](255, true)
local crit_chance_color_rgb = InputUtils.apply_color_to_input_text("Critical Hit Chance", crit_color)
local crit_chance_r_color_rgb = InputUtils.apply_color_to_input_text("Critical Strike Chance", crit_color)
local crit_hit_color_rgb = InputUtils.apply_color_to_input_text("Critical Hit Damage", crit_color)

-- DAMAGE
local damage_color = Color[mod:get("damage_text_colour")](255, true)
local damage_color_rgb = InputUtils.apply_color_to_input_text("Damage", damage_color)

-- STAMINA
local stamina_color = Color[mod:get("stamina_text_colour")](255, true)
local stamina_color_rgb = InputUtils.apply_color_to_input_text("Stamina", stamina_color)

-- WEAK SPOT
local weakspot_color = Color[mod:get("weakspot_text_colour")](255, true)
local weakspot4_color_rgb = InputUtils.apply_color_to_input_text("Weak Spot Damage", weakspot_color)

mod.localization_templates = {
-- Fixes and overhauls by xsSplater
-- {	id = "some_id_here",
	-- loc_keys = {"loc_code_of_element",}, -- Enable Debug mode in WhatTheLocalization mod settings
	-- locales = {"zh-cn",}, -- de|en|es|fr|it|pl|ru|...
	-- handle_func = function(locale, value)
	-- return "Your variant of game String." end},

-- ==============================================================WEAPON PERKS

-- ____________________________________________________Melee
{	id = "weap_bb0_ext_en",
	loc_keys = {"loc_trait_melee_common_wield_increased_armored_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{damage:%s}伤害对防弹敌人" end},
{	id = "weap_bb1_ext_en",
	loc_keys = {"loc_trait_melee_common_wield_increased_berserker_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{damage:%s}伤害对变种人、陷阱手、渣滓狂暴者、血痂渣滓喷火兵" end},
{	id = "weap_bb2_ext_en",
	loc_keys = {"loc_trait_melee_common_wield_increased_disgustingly_resilient_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{damage:%s}伤害对瘟疫行尸、瘟疫猎犬、瘟疫爆破手" end},
{	id = "weap_bb3_ext_en",
	loc_keys = {"loc_trait_melee_common_wield_increased_resistant_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{damage:%s}伤害对不屈敌人" end},
{	id = "weap_bb4_ext_en",
	loc_keys = {"loc_trait_melee_common_wield_increased_super_armor_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{damage:%s}伤害对硬壳敌人" end},
{	id = "weap_bb5_ext_en",
	loc_keys = {"loc_trait_melee_common_wield_increased_unarmored_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{damage:%s}伤害对无甲敌人" end},
{	id = "weap_bb6_ext_en",
	loc_keys = {"loc_trait_melee_common_wield_increase_critical_hit_chance_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{crit_chance:%s}近战暴击几率（加法）" end},
{	id = "weap_bb7_ext_en",
	loc_keys = {"loc_trait_melee_common_wield_wield_increase_critical_strike_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{crit_damage:%s}近战暴击伤害（加法，实际伤害加成极低）" end},
{	id = "weap_bb8_ext_en",
	loc_keys = {"loc_trait_melee_common_wield_increase_horde_enemy_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{damage:%s}伤害对瘟疫行尸和呻吟者（尸潮小僵尸）" end},
{	id = "weap_bb9_ext_en",
	loc_keys = {"loc_trait_melee_common_wield_increase_elite_enemy_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{damage:%s}伤害对精英敌人" end},
{	id = "weap_bb10_ext_en",
	loc_keys = {"loc_trait_melee_common_wield_increase_special_enemy_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{damage:%s}伤害对专家敌人" end},
{	id = "weap_bb11_ext_en",
	loc_keys = {"loc_trait_melee_common_wield_increase_stamina_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "手持此武器时体力上限{stamina:%s}" end},
{	id = "weap_bb12_ext_en",
	loc_keys = {"loc_trait_melee_common_wield_increase_weakspot_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{weakspot_damage:%s}弱点伤害（加法，实际伤害加成极低）" end},

-- ____________________________________________________Ranged
{	id = "weap_db0_ext_en",
	loc_keys = {"loc_trait_ranged_common_wield_armored_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{damage:%s}伤害对防弹敌人" end},
{	id = "weap_db1_ext_en",
	loc_keys = {"loc_trait_ranged_common_wield_berserker_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{damage:%s}伤害对变种人、陷阱手、渣滓狂暴者、血痂渣滓喷火兵" end},
{	id = "weap_db2_ext_en",
	loc_keys = {"loc_trait_ranged_common_wield_disgustinglyresilient_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{damage:%s}伤害对瘟疫行尸、瘟疫猎犬、瘟疫爆破手" end},
{	id = "weap_db3_ext_en",
	loc_keys = {"loc_trait_ranged_common_wield_resistant_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{damage:%s}伤害对不屈敌人" end},
{	id = "weap_db4_ext_en",
	loc_keys = {"loc_trait_ranged_common_wield_superarmor_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{damage:%s}伤害对硬壳敌人" end},
{	id = "weap_db5_ext_en",
	loc_keys = {"loc_trait_ranged_common_wield_unarmored_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{damage:%s}伤害对无甲敌人" end},
{	id = "weap_db6_ext_en",
	loc_keys = {"loc_trait_ranged_common_wield_increase_crit_chance_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{crit_chance:%s}远程暴击几率（加法）" end},
{	id = "weap_db7_ext_en",
	loc_keys = {"loc_trait_ranged_common_wield_wield_increase_critical_strike_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{crit_damage:%s}暴击伤害（加法，实际伤害加成极低）" end},
{	id = "weap_db8_ext_en",
	loc_keys = {"loc_trait_ranged_common_wield_increase_elite_enemy_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{damage:%s}伤害对精英敌人" end},
{	id = "weap_db9_ext_en",
	loc_keys = {"loc_trait_ranged_common_wield_increase_horde_enemy_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{damage:%s}伤害对瘟疫行尸和呻吟者（尸潮小僵尸）" end},
{	id = "weap_db10_ext_en",
	loc_keys = {"loc_trait_ranged_common_wield_increase_special_enemy_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{damage:%s}伤害对专家敌人" end},
{	id = "weap_db11_ext_en",
	loc_keys = {"loc_trait_ranged_common_wield_increase_stamina_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{stamina:%s}远程武器时体力上限" end},
{	id = "weap_db12_ext_en",
	loc_keys = {"loc_trait_ranged_common_wield_increase_weakspot_damage_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{weakspot_damage:%s}弱点伤害（加法，实际伤害加成极低）" end},
	{	id = "weap_db13_ext_en",
	loc_keys = {"loc_trait_ranged_common_wield_increase_reload_speed_desc",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "{reload_speed:%s}换弹速度（4级实际5.97%）" end},
	
    {	id = "loc_popup_description_slow_internet",
	loc_keys = {"loc_popup_description_slow_internet",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "游戏链接缓慢，尝试更换加速器节点" end},
    {	id = "loc_popup_description_afk_kicked",--1014
	loc_keys = {"loc_popup_description_afk_kicked",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "因长时间不活跃被踢出" end},
	{	id = "loc_disconnect_by_kick",--1015
	loc_keys = {"loc_disconnect_by_kick",},
	locales = {"zh-cn",},
	handle_func = function(locale, value)
	return "被队友投票踢出" end},

-- FOR TESTS ONLY!!!
-- {id = "weap_testum00",
-- loc_keys = {
-- "",},
-- locales = {"zh-cn",},
-- handle_func = function(locale, value)
-- return string.gsub(value, "{", "(")
-- end,},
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

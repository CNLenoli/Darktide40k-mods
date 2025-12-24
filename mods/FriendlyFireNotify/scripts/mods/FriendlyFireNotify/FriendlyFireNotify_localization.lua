local InputUtils = require("scripts/managers/input/input_utils")

local localizations = {
	mod_title = {
		en = "Friendly Fire Notify",
		ru = "Уведомления об уроне союзников",
		["zh-cn"] = "友军伤害提示",
	},
	mod_description = {
		en = "FriendlyFireNotify - Shows notifications when you take damage from teammates.",
		ru = "FriendlyFireNotify - Показывает уведомления при получении урона от сокомандников.",
		["zh-cn"] = "友军伤害提示 - 显示队友对你造成伤害的通知。",
	},
	min_damage_threshold = {
		en = "Minimum damage threshold",
		ru = "Минимальный порог урона",
		["zh-cn"] = "最小伤害阈值",
	},
	show_total_damage = {
		en = "Show total damage from player",
		ru = "Показывать общий урон от игрока",
		["zh-cn"] = "显示来自玩家的总伤害",
	},
	show_team_total_damage = {
		en = "Show total damage from team",
		ru = "Показывать общий урон от команды",
		["zh-cn"] = "显示来自队伍的总伤害",
	},
	notification_coalesce_time = {
		en = "Damage aggregation window (sec)",
		ru = "Окно агрегации урона (сек)",
		["zh-cn"] = "伤害聚合窗口（秒）",
	},
	notification_duration_time = {
		en = "Notification display time (sec)",
		ru = "Время показа уведомления (сек)",
		["zh-cn"] = "通知显示时间（秒）",
	},
	notification_background_color = {
		en = "Notification background color",
		ru = "Цвет фона уведомления",
		["zh-cn"] = "通知背景颜色",
	},
	notification_background_color_outgoing = {
		en = "Outgoing notification background",
		ru = "Фон уведомлений (урон союзникам)",
		["zh-cn"] = "造成伤害通知背景",
	},
	show_incoming_notifications = {
		en = "Show notifications from teammates",
		ru = "Показывать урон от союзников",
		["zh-cn"] = "显示来自队友的通知",
	},
	show_outgoing_notifications = {
		en = "Show notifications to teammates",
		ru = "Показывать урон по союзникам",
		["zh-cn"] = "显示对队友造成伤害的通知",
	},
	friendly_fire_line1_self = {
		en = "You damaged yourself",
		ru = "Вы нанесли себе",
		["zh-cn"] = "你对自己造成了",
	},
	friendly_fire_line1_ally = {
		en = "Player %s damaged you",
		ru = "Игрок %s нанес вам",
		["zh-cn"] = "玩家 %s 对你造成了",
	},
	friendly_fire_line1_unknown = {
		en = "You took incidental damage",
		ru = "Вы получили побочный урон",
		["zh-cn"] = "你受到了意外伤害",
	},
	friendly_fire_damage_suffix = {
		en = "%s damage",
		ru = "%s урона",
		["zh-cn"] = "%s 伤害",
	},
	friendly_fire_total_suffix = {
		en = " (total %s)",
		ru = " (всего %s)",
		["zh-cn"] = "（总计 %s）",
	},
	friendly_fire_total_line = {
		en = "Total damage from player: %s",
		ru = "Общий урон от игрока: %s",
		["zh-cn"] = "来自玩家的总伤害：%s",
	},
	friendly_fire_team_total = {
		en = "Team total damage: %s",
		ru = "Общий урон от команды: %s",
		["zh-cn"] = "队伍总伤害：%s",
	},
	friendly_fire_kill_line1_ally = {
		en = "Player %s killed you",
		ru = "Игрок %s убил вас",
		["zh-cn"] = "玩家 %s 击杀了你",
	},
	friendly_fire_kill_total = {
		en = "total %s",
		ru = "всего %s",
		["zh-cn"] = "总计 %s",
	},
	friendly_fire_kill_team_total = {
		en = "Team total kills %s",
		ru = "Общие убийства от команды %s",
		["zh-cn"] = "队伍总击杀数 %s",
	},
	friendly_fire_outgoing_line1_ally = {
		en = "You damaged player %s",
		ru = "Вы нанесли урон игроку %s",
		["zh-cn"] = "你对玩家 %s 造成了",
	},
	friendly_fire_outgoing_line1_unknown = {
		en = "You dealt incidental damage",
		ru = "Вы нанесли побочный урон",
		["zh-cn"] = "你造成了意外伤害",
	},
	friendly_fire_outgoing_team_total = {
		en = "Your total team damage: %s",
		ru = "Ваш общий урон по союзникам: %s",
		["zh-cn"] = "你对队友的总伤害：%s",
	},
	friendly_fire_outgoing_kill_line1_ally = {
		en = "You killed player %s",
		ru = "Вы убили игрока %s",
		["zh-cn"] = "你击杀了玩家 %s",
	},
	friendly_fire_outgoing_kill_team_total = {
		en = "Your total team kills %s",
		ru = "Ваши убийства союзников всего %s",
		["zh-cn"] = "你对队友的总击杀数 %s",
	},
	friendly_fire_damage_word_one = {
		en = "damage",
		ru = "урон",
		["zh-cn"] = "伤害",
	},
	friendly_fire_damage_word_other = {
		en = "damage",
		ru = "урона",
		["zh-cn"] = "伤害",
	},
	friendly_fire_unknown_player = {
		en = "Unknown",
		ru = "Неизвестный",
		["zh-cn"] = "未知",
	},
	friendly_fire_unknown_account = {
		en = "Unknown",
		ru = "Неизвестный",
		["zh-cn"] = "未知",
	},
	friendly_fire_source_suffix = {
		en = "via %s",
		ru = "через %s",
		["zh-cn"] = "通过 %s",
	},
	fire_barrel_explosion = {
		en = "barrel explosion",
		ru = "взрыв бочки",
		["zh-cn"] = "燃料桶爆炸",
	},
	fire_barrel_explosion_close = {
		en = "barrel explosion",
		ru = "взрыв бочки",
		["zh-cn"] = "燃料桶爆炸",
	},
	barrel_explosion_close = {
		en = "barrel explosion",
		ru = "взрыв бочки",
		["zh-cn"] = "燃料桶爆炸",
	},
	barrel_explosion = {
		en = "barrel explosion",
		ru = "взрыв бочки",
		["zh-cn"] = "燃料桶爆炸",
	},
	liquid_area_fire_burning_barrel = {
		en = "barrel fire",
		ru = "огонь от бочки",
		["zh-cn"] = "燃料桶火焰",
	},
	liquid_area_fire_burning = {
		en = "fire",
		ru = "огонь",
		["zh-cn"] = "火焰",
	},
	flame_grenade_liquid_area_fire_burning = {
		en = "fire",
		ru = "огонь",
		["zh-cn"] = "火焰",
	},
	grenadier_liquid_fire_burning = {
		en = "fire",
		ru = "огонь",
		["zh-cn"] = "火焰",
	},
	cultist_flamer_liquid_fire_burning = {
		en = "fire",
		ru = "огонь",
		["zh-cn"] = "火焰",
	},
	renegade_flamer_liquid_fire_burning = {
		en = "fire",
		ru = "огонь",
		["zh-cn"] = "火焰",
	},
	flamer_backpack_explosion = {
		en = "flamer backpack explosion",
		ru = "взрыв ранца огнемета",
		["zh-cn"] = "喷火器背包爆炸",
	},
	flamer_backpack_explosion_close = {
		en = "flamer backpack explosion",
		ru = "взрыв ранца огнемета",
		["zh-cn"] = "喷火器背包爆炸",
	},
	interrupted_flamer_backpack_explosion = {
		en = "flamer backpack explosion",
		ru = "взрыв ранца огнемета",
		["zh-cn"] = "喷火器背包爆炸",
	},
	interrupted_flamer_backpack_explosion_close = {
		en = "flamer backpack explosion",
		ru = "взрыв ранца огнемета",
		["zh-cn"] = "喷火器背包爆炸",
	},
	poxwalker_explosion = {
		en = "poxburster explosion",
		ru = "взрыв чумного взрывуна",
		["zh-cn"] = "瘟疫爆裂体爆炸",
	},
	poxwalker_explosion_close = {
		en = "poxburster explosion",
		ru = "взрыв чумного взрывуна",
		["zh-cn"] = "瘟疫爆裂体爆炸",
	},
}

local function readable(text)
	local readable_string = ""
	for token in string.gmatch(text, "([^_]+)") do
		local first = string.sub(token, 1, 1)
		token = string.format("%s%s", string.upper(first), string.sub(token, 2))
		readable_string = string.trim(string.format("%s %s", readable_string, token))
	end
	return readable_string
end

local color_names = Color.list
for _, color_name in ipairs(color_names) do
	local color_values = Color[color_name](100, true)
	local text = InputUtils.apply_color_to_input_text(readable(color_name), color_values)
	localizations[color_name] = {
		en = text,
	}
end

return localizations
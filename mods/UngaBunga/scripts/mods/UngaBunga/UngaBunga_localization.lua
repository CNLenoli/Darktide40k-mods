local function cf(text, color_name)
	local color = Color[color_name](255, true)
	return string.format("{#color(%s,%s,%s)}", color[2], color[3], color[4]) .. text .. "{#color(203,203,203)}"
end

return {
	-- Mod Details
	mod_name = {
		en = "自动蓄力近战攻击",
		["zh-tw"] = "自動重擊",
	},
	mod_description = {
		en = "此mod不再更新，内容整合至战斗序列。当未启用自动轻击时，按住鼠标左键将会在蓄力最大时，自动进行近战武器蓄力攻击",
		["zh-tw"] = "把他們狠狠砸爛，長官！",
	},
	-- Debug
	debug = {
		en = "测试模式",
		["zh-tw"] = "除錯模式",
	},
	-- Groups
	global = {
		en = "全局设置",
		["zh-tw"] = "全域設定",
	},
	keybinds = {
		en = "快捷键",
		["zh-tw"] = "按鍵設定",
	},
	per_weapon = {
		en = "具体武器单独设置",
		["zh-tw"] = "個別武器設定",
	},
	-- Keybinds
	toggle_bind = {
		en = "模组开关",
		["zh-tw"] = "模組開關按鍵",
	},
	toggle_bind_tooltip = {
		en = "按下时，模块的状态（启用/禁用）反转。",
		["zh-tw"] = "按下後，模組的狀態（啟用/禁用）將被反轉。",
	},
	toggle_bind_held = {
		en = "Mod切换键绑定（保持）",
		["zh-tw"] = "模組開關按鍵（長按）",
	},
	toggle_bind_held_tooltip = {
		en = "按下时，模块的状态（启用/禁用）反转；释放后状态将恢复.",
		["zh-tw"] = "按下後，模組的狀態（啟用/禁用）將被反轉；當釋放時，狀態將恢復。",
	},
	cancel_toggle_bind = {
		en = "阻止/特殊取消键绑定",
		["zh-tw"] = "阻擋/特殊取消按鍵",
	},
	cancel_toggle_bind_tooltip = {
		en = "按下后，格挡或特殊攻击会取消重攻击链.",
		["zh-tw"] = "按下後，模組將使用阻擋或特殊攻擊取消重型攻擊鏈。",
	},
	cancel_toggle_bind_held = {
		en = "格挡/特殊取消键绑定（保持）",
		["zh-tw"] = "阻擋/特殊取消按鍵（長按）",
	},
	cancel_toggle_bind_held_tooltip = {
		en = "按下后，格挡或特殊攻击将取消重攻击链；释放后，取消行为将恢复.",
		["zh-tw"] = "按下後，模組將使用阻擋或特殊攻擊取消重型攻擊鏈；當釋放時，取消行為將恢復。",
	},
	attack_bind = {
		en = "攻击键绑定（保持）",
		["zh-tw"] = "攻擊按鍵（長按）",
	},
	--[[ WIP ]
	attack_bind_toggle = {
		en = "Attack Keybind",
		["zh-tw"] = "攻擊按鍵",
	},
	--]]
	attack_bind_tooltip = {
		en = string.format("按下时，mod将管理重型攻击，就像按下正常的主要攻击输入一样。\n如果设置了此快捷键绑定，则使用正常主攻击输入进行的攻击不会被mod修改.")
	},
	verbose = {
		en = "切换时通知",
		["zh-tw"] = "開關通知",
	},
	verbose_tooltip = {
		en = "如果启用，按下非按住的切换键绑定时将显示一条消息.",
		["zh-tw"] = "若啟用，當非長按開關按鍵被按下時，將顯示一條消息。",
	},
	-- Global Settings
	general = {
		en = "一般设定",
		["zh-tw"] = "一般設定",
	},
	enabled = {
		en = "启用模组",
		["zh-tw"] = "模組啟用",
	},
	block_cancel = {
		en = "格挡取消",
		["zh-tw"] = "阻擋取消",
	},
	block_cancel_tooltip = {
		en = "如果启用，将在格挡后自动取消攻击，以便武器复读第一击\n当你开启自动轻击时，也会让自动轻击变为复读第一击，不过我们特地做了削弱化设定，所以不会像过去的自动第一击那样超模\n这可能导致部分武器比如动力剑失去充能，谨慎开启此功能.",
		["zh-tw"] = "若啟用，模組將在攻擊後阻擋取消，以便僅在武器的連擊序列中重複第一次攻擊。",
	},
	cancel = {
		en = "格挡/特殊取消",
		["zh-tw"] = "阻擋/特殊取消",
	},
	cancel_tooltip = {
		en = "如果启用，格挡或特殊攻击会取消重攻击链.",
		["zh-tw"] = "若啟用，模組將使用阻擋或特殊攻擊取消重型攻擊鏈。",
	},
	cancel_mode = {
		en = "取消模式",
		["zh-tw"] = "取消模式",
	},
	block = {
		en = "格挡",
		["zh-tw"] = "阻擋",
	},
	special = {
		en = "特殊",
		["zh-tw"] = "特殊",
	},
	-- Thrust Settings
	thrust = {
		en = "助推设置",
		["zh-tw"] = "推進",
	},
	max_stacks = {
		en = "助推层数",
		["zh-tw"] = "推進層數",
	},
	thrust_tooltip = {
		en = string.format("如果设置为0，就视为你没带助推祝福直接发动蓄力重击\n如果设置1~3，则在蓄力至指定层数时，自动发起蓄力重击.\n也会受'步稳行远'祝福影响",
		cf("Also affects 'Slow and Steady' Blessing.","ui_disabled_text_color")),
		["zh-tw"] = string.format("若設為 0 或未裝備推進，重型攻擊將盡快啟動。否則，它們將延遲到達到指定的層數為止。\n%s",
		cf("也影響「緩慢而確實」祝福。","ui_disabled_text_color")),
	},
	stacks = {
		en = "助推层数",
		["zh-tw"] = "推進層數",
	},
	split_specials = {
		en = "启用特殊助推层数堆叠",
		["zh-tw"] = "啟用特殊推進層數",
	},
	split_specials_tooltip = {
		en = "如果启用，特殊攻击将使用自己的推力堆叠设置，与常规攻击分开",
		["zh-tw"] = "如果启用，特殊攻击将使用自己的推力堆叠设置，与常规攻击分开。",
	},
	max_special_stacks = {
		en = "助推层数（特殊攻击）",
		["zh-tw"] = "助推层数（特殊攻击）",
	},
	thrust_special_tooltip = {
		en = "功能与“助推层数”相同，但仅适用于在武器“特殊”状态下进行的攻击.",
		["zh-tw"] = "功能与“助推层数”相同，但仅适用于武器处于“特殊充能”状态时发起的攻击（比如动力剑、雷锤充电）",
	},
	-- Weapon Settings
	weapon_selector = {
		en = "武器选择",
		["zh-tw"] = "武器選擇",
	},
	weapon_general = {
		en = "常规设置",
		["zh-tw"] = "一般設定",
	},
	weapon_enabled = {
		en = "武器开启",
		["zh-tw"] = "武器覆蓋啟用",
	},
	weapon_enabled_tooltip = {
		en = "如果启用，将使用这些设置，而不是所选武器的全局设置.",
		["zh-tw"] = "若啟用，這些設定將用於所選武器，而不是全域設定。",
	},
	weapon_block_cancel = {
		en = "格挡取消",
		["zh-tw"] = "阻擋取消",
	},
	weapon_cancel = {
		en = "格挡/特殊取消",
		["zh-tw"] = "阻擋/特殊取消",
	},
	weapon_cancel_mode = {
		en = "取消模式",
		["zh-tw"] = "取消模式",
	},
	weapon_thrust = {
		en = "助推",
		["zh-tw"] = "推進",
	},
	weapon_max_stacks = {
		en = "助推层数",
		["zh-tw"] = "推進層數",
	},
	weapon_split_specials = {
		en = "开启助推层数（武器附魔）",
		["zh-tw"] = "啟用特殊推進層數",
	},
	weapon_max_special_stacks = {
		en = "助推层数（武器附魔）",
		["zh-tw"] = "推進層數（特殊攻擊）",
	},
	reset_group = {
		en = "重置设置",
		["zh-tw"] = "重置設定",
	},
	reset = {
		en = "重置所有你修改的设置",
		["zh-tw"] = "重置所有武器設定",
	},
	-- Weapon names
	-- OGRYN ONLY
	ogryn_combatblade_p1_m1 = {
		en = "克鲁克砍刀MK.6",
		["zh-tw"] = "VI(六)型砍刀(克魯克)",
	},
	ogryn_combatblade_p1_m2 = {
		en = "蛮牛屠夫砍刀MK.3",
		["zh-tw"] = "III(三)型砍刀(蠻牛屠夫)",
	},
	ogryn_combatblade_p1_m3 = {
		en = "克鲁克砍刀MK.4",
		["zh-tw"] = "IV(四)型砍刀(克魯克)",
	},
	ogryn_gauntlet_p1_m1 = {
		en = "布拉斯图姆掷弹兵臂铠MK.3",
		["zh-tw"] = "III(三)型擲彈兵臂鎧(布拉斯托姆)",
	},
	ogryn_club_p1_m1 = {
		en = "蛮脑子公厕铲MK.3",
		["zh-tw"] = "III(三)型廁所鏟(兇殘)",
	},
	ogryn_club_p1_m2 = {
		en = "蛮脑子公厕铲MK.19",
		["zh-tw"] = "XIX(十九)型廁所鏟(兇殘)",
	},
	ogryn_club_p1_m3 = {
		en = "蛮脑子公厕铲MK.5",
		["zh-tw"] = "V(五)型廁所鏟(兇殘)",
	},
	ogryn_club_p2_m1 = {
		en = "布伦特精品恶霸棍棒MK.1",
		["zh-tw"] = "I(一)型惡霸棍棒(布倫特專用)",
	},
	ogryn_club_p2_m2 = {
		en = "布伦特之傲恶霸棍棒MK.2",
		["zh-tw"] = "II(二)型惡霸棍棒(布倫特得意之作)",
	},
	ogryn_club_p2_m3 = {
		en = "布伦特的痛击者恶霸棍棒MK.3B",
		["zh-tw"] = "IIIb(3B)型惡霸棍棒(布倫特猛擊)",
	},
	ogryn_pickaxe_2h_p1_m1 = {
		en = "布兰克斯鹤嘴锄MK.1A",
		["zh-tw"] = "Ia(1A)型戴維爾戰鎬(布蘭克斯)",
	},
	ogryn_pickaxe_2h_p1_m2 = {
		en = "博罗维亚鹤嘴锄MK.3",
		["zh-tw"] = "III(三)型戴維爾戰鎬(博羅維安)",
	},
	ogryn_pickaxe_2h_p1_m3 = {
		en = "卡拉索斯鹤嘴锄MK.2",
		["zh-tw"] = "II(二)型戴維爾戰鎬(卡索拉斯)",
	},
	ogryn_powermaul_p1_m1 = {
		en = "阿喀琉斯动力锤MK.1",
		["zh-tw"] = "I(一)型動力鎚(阿克利斯)",
	},
	--[[ THESE WEAPONS AREN'T ACCESSIBLE IN-GAME YET
	ogryn_powermaul_p1_m2 = {
		en = "欧格里斯动力锤MK.2C",
	},
	ogryn_powermaul_p1_m3 = {
		en = "??? Mk ??? Power Maul",
	},
	--]]
	ogryn_powermaul_slabshield_p1_m1 = {
		en = "奥罗克斯作战大锤与板砖大盾MK.2&MK.3",
		["zh-tw"] = "Orox 第II(二)型 與 第III(三)型作戰大鎚與板盾",
	},
	-- PSYKER ONLY
	forcesword_p1_m1 = {
		en = "朦胧力场剑MK.2",
		["zh-tw"] = "II(二)型烈焰力場劍(朦朧)",
	},
	forcesword_p1_m2 = {
		en = "得摩斯力场剑MK.4",
		["zh-tw"] = "IV(四)型烈焰力場劍(戴莫斯)",
	},
	forcesword_p1_m3 = {
		en = "伊利西斯力场剑MK.5",
		["zh-tw"] = "V(五)型烈焰力場劍(伊利斯))",
	},
	forcesword_2h_p1_m1 = {
		en = "圣约炙焰力场巨剑MK.6",
		["zh-tw"] = "VI(六)型烈焰力場巨劍(誓約)",
	},
	forcesword_2h_p1_m2 = {
		en = "圣约炙焰力场巨剑MK.8",
		["zh-tw"] = "VIII(八)型烈焰力場巨劍(誓約)",
	},
	-- VETERAN ONLY
	powersword_p1_m1 = {
		en = "丑闻动力剑MK.3",
		["zh-tw"] = "III(三)型動力劍(斯干達)",
	},
	powersword_p1_m2 = {
		en = "阿喀琉斯动力剑MK.6",
		["zh-tw"] = "VI(六)型動力劍(阿克利斯)",
	},
	combataxe_p3_m1 = {
		en = "军务部工兵铲MK.1",
		["zh-tw"] = "I(一)型工兵鏟(軍務部)",
	},
	combataxe_p3_m2 = {
		en = "军务部工兵铲MK.3",
		["zh-tw"] = "III(三)型工兵鏟(軍務部)",
	},
	combataxe_p3_m3 = {
		en = "军务部工兵铲MK.7",
		["zh-tw"] = "VII(七)型工兵鏟(軍務部)",
	},
	-- ZEALOT ONLY
	chainsword_2h_p1_m1 = {
		en = "泰格鲁斯重型开膛剑MK.3",
		["zh-tw"] = "III(三)型重型開膛劍(泰格魯斯)",
	},
	chainsword_2h_p1_m2 = {
		en = "泰格鲁斯重型开膛剑MK.15",
		["zh-tw"] = "XV(十五)型重型開膛劍(泰格魯斯)",
	},
	powermaul_2h_p1_m1 = {
		en = "激愤粉碎者MK.4E",
		["zh-tw"] = "IVe(4E)型碾壓者(憤怒)",
	},
	powersword_2h_p1_m1 = {
		en = "军务部圣物剑MK.10",
		["zh-tw"] = "X(十)型上古神刃(軍務部)",
	},
	powersword_2h_p1_m2 = {
		en = "军务部圣物剑MK.2",
		["zh-tw"] = "II(二)型上古神刃(軍務部)",
	},
	thunderhammer_2h_p1_m1 = {
		en = "十字星雷霆锤MK.2",
		["zh-tw"] = "II(二)型雷鎚(十字星)",
	},
	thunderhammer_2h_p1_m2 = {
		en = "铁盔雷霆锤MK.4",
		["zh-tw"] = "IV(四)型雷鎚(鐵盔)",
	},
	-- SHARED (HUMAN)
	chainaxe_p1_m1 = {
		en = "俄瑞斯蒂斯突击链锯斧MK.4",
		["zh-tw"] = "IV(四)型突擊鏈斧(奧瑞斯特斯)",
	},
	chainaxe_p1_m2 = {
		en = "俄瑞斯蒂斯突击链锯斧MK.12",
		["zh-tw"] = "XII(十二)型突擊鏈斧(奧瑞斯特斯)",
	},
	chainsword_p1_m1 = {
		en = "卡迪亚突击链锯剑MK.4",
		["zh-tw"] = "IV(四)型突擊鏈鋸劍(卡迪亞)",
	},
	chainsword_p1_m2 = {
		en = "卡迪亚突击链锯剑MK.13G",
		["zh-tw"] = "XIIIg(13G)型突擊鏈鋸劍(卡迪亞)",
	},
	combataxe_p1_m1 = {
		en = "拉沙德战斧MK.3",
		["zh-tw"] = "III(三)型戰鬥斧(拉沙德)",
	},
	combataxe_p1_m2 = {
		en = "安塔克斯战斧MK.5",
		["zh-tw"] = "V(五)型戰鬥斧(安塔克斯)",
	},
	combataxe_p1_m3 = {
		en = "阿喀琉斯战斧MK.8",
		["zh-tw"] = "VIII(八)型戰鬥斧(阿克利斯)",
	},
	combataxe_p2_m1 = {
		en = "亚托克斯战术斧MK.2",
		["zh-tw"] = "II(二)型戰術斧(埃托克斯)",
	},
	combataxe_p2_m2 = {
		en = "亚托克斯战术斧MK.4",
		["zh-tw"] = "IV(四)型戰術斧(埃托克斯)",
	},
	combataxe_p2_m3 = {
		en = "亚托克斯战术斧MK.7",
		["zh-tw"] = "VII(七)型戰術斧(埃托克斯)",
	},
	combatknife_p1_m1 = {
		en = "卡塔昌战斗利刃MK.3",
		["zh-tw"] = "III(三)型戰刃(卡塔昌)",
	},
	combatknife_p1_m2 = {
		en = "卡塔昌战斗利刃MK.6",
		["zh-tw"] = "VI(六)型戰刃(卡塔昌)",
	},
	combatsword_p1_m1 = {
		en = "恶魔之爪卡塔昌剑MK.1",
		["zh-tw"] = "I(一)型「惡魔之爪」劍(卡塔昌)",
	},
	combatsword_p1_m2 = {
		en = "恶魔之爪卡塔昌剑MK.4",
		["zh-tw"] = "IV(四)型「惡魔之爪」劍(卡塔昌)",
	},
	combatsword_p1_m3 = {
		en = "恶魔之爪卡塔昌剑MK.7",
		["zh-tw"] = "VII(七)型「惡魔之爪」劍(卡塔昌)",
	},
	combatsword_p2_m1 = {
		en = "特托尔斯基重剑MK.6",
		["zh-tw"] = "VI(六)型重劍(圖妥斯基)",
	},
	combatsword_p2_m2 = {
		en = "特托尔斯基重剑MK.7",
		["zh-tw"] = "VII(七)型重劍(圖妥斯基)",
	},
	combatsword_p2_m3 = {
		en = "特托尔斯基重剑MK.9",
		["zh-tw"] = "IX(九)型重劍(圖妥斯基)",
	},
	combatsword_p3_m1 = {
		en = "马克贝恩决斗剑MK.2",
		["zh-tw"] = "II(二)型決鬥劍(馬卡比安)",
	},
	combatsword_p3_m2 = {
		en = "马克贝恩决斗剑MK.4",
		["zh-tw"] = "IV(四)型決鬥劍(馬卡比安)",
	},
	combatsword_p3_m3 = {
		en = "马克贝恩决斗剑MK.5",
		["zh-tw"] = "V(五)型決鬥劍(馬卡比安)",
	},
	powermaul_p1_m1 = {
		en = "阿格尼震慑锤MK.1A",
		["zh-tw"] = "Ia(1A)型電擊錘(阿格尼)",
	},
	powermaul_p1_m2 = {
		en = "军务部震慑锤MK.3",
		["zh-tw"] = "III(三)型電擊錘(軍務部)",
	},
}



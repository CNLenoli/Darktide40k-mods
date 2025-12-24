local gold = { 255, 186, 9 }

return {
	mod_name = {
		en = "DarkCache",
		["zh-cn"] = "暗潮缓存",
	},
	mod_description = {
		en = "预取和缓存哀星号中可访问的大多数菜单，消除了打开菜单时的任何延迟。哀星号本身的缓存和预加载也得到支持，可以显著减少哀星号和灵能室的加载时间，但也可以显著增加内存使用量.",
	},
	cache_group_credits_store = {
		en = "Armoury Caching",
		["zh-cn"] = "武器商店缓存",
	},
	cache_item_credits_store = {
		en = "征用武器和古玩"
	},
	cache_item_credits_store_description = {
		en = "切换军械库的请求存储的缓存."
	},
	cache_item_credits_goods_store = {
		en = "布伦特军械库"
	},
	cache_item_credits_goods_store_description = {
		en = "切换布伦特军械库的缓存."
	},
	cache_group_marks_store = {
		en = "梅尔克爵士的请购单"
	},
	cache_item_contracts_list = {
		en = "合同"
	},
	cache_item_contracts_list_description = {
		en = "Toggles whether the contracts list should be prefetched and cached. The contracts list will be prefetched when entering the Mourningstar, and expire when you enter a mission.",
		["zh-cn"] = "开关是否应该预读取和缓存每周协议列表。协议列表会在进入哀星号时预读取，并在进入任务时过期。",
	},
	cache_item_marks_store_temporary = {
		en = "限时收购"
	},
	cache_item_marks_store_temporary_description = {
		en = "切换梅尔克有限采集存储的缓存."
	},
	cache_item_marks_store = {
		en = "神秘收购"
	},
	cache_item_marks_store_description = {
		en = "切换梅尔克神秘收购商店的缓存."
	},
	cache_group_credits_cosmetics_store = {
		en = "福利社"
	},
	cache_item_credits_cosmetics_store = {
		en = "化妆品"
	},
	cache_item_credits_cosmetics_store_description = {
		en = "切换小卖部化妆品专卖店的缓存."
	},
	cache_item_credits_weapon_cosmetics_store = {
		en = "武器化妆品"
	},
	cache_item_credits_weapon_cosmetics_store_description = {
		en = "切换小卖部武器化妆品商店的缓存."
	},
	cache_group_others = {
		en = "其他缓存"
	},
	cache_item_mission_board = {
		en = "Mission Board",
		["zh-cn"] = "任务面板缓存",
	},
	cache_item_mission_board_description = {
		en = "Toggles whether the mission board should prefetch and cache mission information. This cache expires whenever a mission expires so it probably prefetches too often if anything.",
		["zh-cn"] = "开关是否应该预读取和缓存任务信息。缓存会在任一任务过期时过期，所以此预读取过程可能会频繁进行。",
	},
	cache_item_premium_store = {
		en = "Premium Store",
		["zh-cn"] = "高级饰品商店缓存",
	},
	cache_item_premium_store_description = {
		en = "切换是否应预取和缓存高级存储.",
	},
	hub_caching = {
		en = "Mourningstar Caching",
		["zh-cn"] = "哀星号缓存",
	},
	hub_caching_description = {
		en = "Causes the game to not release the resources loaded when first loading the Mourningstar. This greatly reduces the time that subsequent loads take, but increases memory usage.",
		["zh-cn"] = "使游戏在首次进入哀星号后不释放已加载的资源。这会大幅度减少后续加载的时间，但会增加内存占用。",
	},
	hub_preloading = {
		en = "哀星号缓存",
	},
	hub_preloading_description = {
		en = "暗潮一开始就造成哀星号的负载。为了实现这一点，必须在加载过程中生成一些数据，因此预加载不会在第一次启动暗潮时发生，而是在随后的启动中发生。如果哀星号缓存被禁用，则此设置无效."
	},
	dev_mode = {
		en = "Developer Mode",
		["zh-cn"] = "开发者模式",
	},
	dev_mode_description = {
		en = "Enables commands and output for dev and debugging purposes.",
		["zh-cn"] = "启用开发者调试用的命令和输出。",
	},
	enabled = {
		en = "enabled",
		["zh-cn"] = "启用",
	},
	disabled = {
		en = "disabled",
		["zh-cn"] = "禁用",
	},
	hub_caching_enabled = {
		en = "{#color(255,0,0)}WARNING{#reset()}: Mourningstar caching will dramatically increase your memory usage and could cause stuttering or crashing on some systems.",
		["zh-cn"] = "这会显著增加内存占用，在某些系统上可能造成卡顿或崩溃。",
	},
	icon_caching = {
		en = "图标缓存"
	},
	icon_caching_description = {
		en = "导致武器、物品和肖像图标在生成后不会卸载，给人一种它们已缓存的印象."
	},
	preload_generate_data_explanation = {
		en = "必须生成哀星号预加载数据。这次不会进行预加载."
	},
	suppress_cache_regen_notification = {
		en = "抑制缓存重新生成弹出菜单"
	},
	suppress_cache_regen_notification_description = {
		en = "阻止出现通知您必须生成预加载缓存的通知."
	},
	group_general_settings = {
		en = "常规设置"
	}
}

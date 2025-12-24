local mod = get_mod("Customization_NPC_clothes")

return {
	mod_name = {
		en = "定制NPC服装",
	},
	mod_description = {
		en = "将可使用的NPC服装覆盖在玩家身上。因为mod没做完所以你只能截图玩，不能在游戏内使用",
	},
    slot_overrides = {
        en = "选项",
    },
    override_body_face = {
        en = "头部",
    },
    override_gear_upperbody = {
        en = "躯干",
    },
    override_body_arms = {
        en = "手臂",
    },
    override_gear_lowerbody = {
        en = "腿部",
    },
    override_gear_extra_cosmetic = {
        en = "额外装饰",
  },
}

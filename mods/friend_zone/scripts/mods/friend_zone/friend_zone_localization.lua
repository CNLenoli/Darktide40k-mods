local mod = get_mod("friend_zone")
local utils = mod:io_dofile("friend_zone/scripts/mods/friend_zone/core/utils")

local init_loc = {
	mod_name = {
		["en"] = "爆炸影响区域提示",
	},
	mod_description = {
		["en"] = "显示手雷、烟雾弹等影响范围（未完成，目前只影响流血雷、破甲雷、烟雾雷、晕雷、核弹）",
	},

	grenade_effects_group = {
		["en"] = "手榴弹影响区域",
	},
	grenade_aim_preview_zone_enabled = {
		["en"] = "手榴弹瞄准预览",
	},
	grenade_aim_preview_zone_enabled_tooltip = {
		["en"] = "手持手榴弹进行瞄准时，显示手榴弹可能会影响到的大致区域",
	},
	smoke_grenade_active_zone_enabled = {
		["en"] = "老兵烟雾弹",
	},
	smoke_grenade_active_zone_enabled_tooltip = {
		["en"] = "显示老兵烟雾弹激活期间的覆盖范围（暂时仅单人模式生效，推荐关闭这个，用烟雾净化协议mod的效果）",
	},
	adamant_grenade_aim_preview_zone_enabled = {
		["en"] = "Arbites Adamant Grenade Aim Preview",
        ["zh-cn"] = "法务官手雷瞄准预览",
	},
	adamant_grenade_aim_preview_zone_enabled_tooltip = {
		["en"] = "Show approximate impact area for Arbites Adamant Grenade while aiming",
        ["zh-cn"] = "瞄准时显示法务官手雷的影响区域",
	},
	shock_mine_active_zone_enabled = {
		["en"] = "Arbites Shock Mine Active Area",
        ["zh-cn"] = "法务官电击地雷活跃区域",
	},
	shock_mine_active_zone_enabled_tooltip = {
		["en"] = "Display active coverage for Arbites Shock Mine (single-player recommended)",
        ["zh-cn"] = "显示电击地雷激活范围（暂推荐单人模式）",
	},
}

local function add_group_loc(group_id, table, subheader)
	-- Use nbsp ( ) instead of regular spaces between characters that should stay on the same line
	-- e.g. for displaying "indents"
	if subheader then
		table[group_id .. "_colour_red"] = {
			["en"] = subheader["en"] .. "\n    Red (%%)\n ",
			["zh-cn"] = subheader["zh-cn"] .. "\n    红色（%%）\n ",
			["ru"] = subheader["ru"] .. "\n    Красный (%%)\n ",
		}
		table[group_id .. "_colour_green"] = {
			["en"] = "    Green (%%)",
			["zh-cn"] = "    绿色（%%）",
			["ru"] = "    Зелёный (%%)",
		}
		table[group_id .. "_colour_blue"] = {
			["en"] = "    Blue (%%)",
			["zh-cn"] = "    蓝色（%%）",
			["ru"] = "    Синий (%%)",
		}
		table[group_id .. "_colour_alpha"] = {
			["en"] = "    Opacity (%%)",
			["zh-cn"] = "    不透明度（%%）",
			["ru"] = "    Прозрачность (%%)",
		}
	else
		table[group_id .. "_colour_red"] = {
			["en"] = "Red (%%)",
			["zh-cn"] = "红色（%%）",
			["ru"] = "Красный (%%)",
		}
		table[group_id .. "_colour_green"] = {
			["en"] = "Green (%%)",
			["zh-cn"] = "绿色（%%）",
			["ru"] = "Зелёный (%%)",
		}
		table[group_id .. "_colour_blue"] = {
			["en"] = "Blue (%%)",
			["zh-cn"] = "蓝色（%%）",
			["ru"] = "Синий (%%)",
		}
		table[group_id .. "_colour_alpha"] = {
			["en"] = "Opacity (%%)",
			["zh-cn"] = "不透明度（%%）",
			["ru"] = "Прозрачность (%%)",
		}
	end
end

local subheaders_loc = {}

local localizations = {}
for key, val in pairs(init_loc) do
	localizations[key] = val
	local match = "_zone_enabled"
	if utils.endswith(key, match) then
		local group_id = utils.strip_end(key, match)
		local subheaders = subheaders_loc[group_id]
		if subheaders then
			for _, v in ipairs(subheaders) do
				add_group_loc(v.group_id, localizations, v.loc)
			end
		else
			add_group_loc(group_id, localizations)
		end
	end
end

return localizations

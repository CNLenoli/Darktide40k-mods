local ProjectileTemplates = require("scripts/settings/projectile/projectile_templates")

local templates = {
    ogryn_frag_grenade_aim = {
        link = false,
        setting_prefix = "grenade_aim_preview",
        zone_group = "grenade_aim",
    },
    vet_frag_grenade_aim = {
        link = false,
        setting_prefix = "grenade_aim_preview",
        zone_group = "grenade_aim",
    },
    vet_krak_grenade_aim = {
        link = false,
        setting_prefix = "grenade_aim_preview",
        zone_group = "grenade_aim",
    },
    vet_smoke_grenade_active = {
        link = true,
        setting_prefix = "smoke_grenade_active",
        zone_group = "smoke_active",
    },
    vet_smoke_grenade_aim = {
        link = false,
        radius = ProjectileTemplates.smoke_grenade.damage.fuse.spawn_unit.unit_template_parameters.outer_radius,
        setting_prefix = "grenade_aim_preview",
        zone_group = "grenade_aim",
    },
    zealot_stun_grenade_aim = {
        link = false,
        setting_prefix = "grenade_aim_preview",
        zone_group = "grenade_aim",
    },
-- 补完：Arbites手雷瞄准预览（基于frag_grenade调整）
    arbites_adamant_grenade_aim = {
        link = false,
        setting_prefix = "adamant_grenade_aim_preview",
        zone_group = "grenade_aim",
        radius = 12,  -- 假设爆炸半径12m，高冲击力
    },
    -- 补完：Arbites电击地雷活跃区域（基于shock_grenade，但作为放置式地雷）
    arbites_shock_mine_active = {
        link = true,
        setting_prefix = "shock_mine_active",
        zone_group = "shock_active",
        radius = 8,  -- 假设半径8m，持续电击
    },
}

return {
    templates = templates,
    events = {
        throw_aim = {
            frag_grenade = "vet_frag_grenade_aim",
            krak_grenade = "vet_krak_grenade_aim",
            ogryn_grenade_frag = "ogryn_frag_grenade_aim",
            shock_grenade = "zealot_stun_grenade_aim",
            smoke_grenade = "vet_smoke_grenade_aim",
            -- 补完：Arbites手雷
            arbites_adamant_grenade = "arbites_adamant_grenade_aim",
        },
        smoke_active = "vet_smoke_grenade_active",
        -- 补完：电击地雷活跃事件
        shock_active = "arbites_shock_mine_active",
    },
}
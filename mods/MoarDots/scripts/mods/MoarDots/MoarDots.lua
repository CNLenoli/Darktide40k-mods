-- File: scripts/mods/MoarDots/MoarDots.lua
local mod = get_mod("MoarDots"); if not mod then return end

-- ------------------------------------------------------------------------------------
-- Settings cache (read once on init; update only inside on_setting_changed)
-- ------------------------------------------------------------------------------------
mod.max_distance              = 35
mod.offset_z                  = 1.0
mod.world_marker_scale        = 1.0
mod.screen_clamp              = true
mod.check_los                 = true
mod.disable_vanilla_boss_bars = false

-- World-markers readiness + pending-boss queue (to avoid template=nil markers)
mod._world_markers_ready      = false
mod._pending_boss_units       = setmetatable({}, { __mode = "k" }) -- weak keys: units won't leak

function mod.on_all_mods_loaded()
    -- Cache once at init (per project rule).
    mod.max_distance              = mod:get("max_distance") or mod.max_distance
    mod.offset_z                  = mod:get("offset_z") or mod.offset_z
    mod.world_marker_scale        = math.clamp(mod:get("world_marker_scale") or mod.world_marker_scale, 0.5, 3.0)
    mod.screen_clamp              = true -- mod:get("screen_clamp")
    mod.check_los                 = true -- mod:get("check_los")
    mod.disable_vanilla_boss_bars = mod:get("disable_vanilla_boss_bars") or false

    -- Ensure classes are registered so our hooks bind safely.
    pcall(require, "scripts/ui/hud/elements/boss_health/hud_element_boss_health")
    pcall(require, "scripts/ui/hud/elements/world_markers/hud_element_world_markers")
end

function mod.on_setting_changed(setting_id)
    if setting_id == "max_distance" then
        mod.max_distance = mod:get("max_distance") or 35
        if mod._marker_template then mod._marker_template.max_distance = mod.max_distance end
    elseif setting_id == "offset_z" then
        mod.offset_z = mod:get("offset_z") or 1.0
        if mod._marker_template then
            local po = mod._marker_template.position_offset
            po[3] = mod.offset_z
        end
    elseif setting_id == "world_marker_scale" then
        local s = math.clamp(mod:get("world_marker_scale") or 1.0, 0.5, 3.0)
        mod.world_marker_scale = s
        if mod._marker_template then
            local BAR_W, BAR_H            = 10, 120
            local BW, BH                  = BAR_W * s, BAR_H * s
            mod._marker_template.size     = { BW, BH }
            mod._marker_template.min_size = { BW, BH }
            mod._marker_template.max_size = { BW, BH }
            -- Existing spawned widgets won't resize live; new markers will use the new scale.
        end
    elseif setting_id == "screen_clamp" then
        mod.screen_clamp = mod:get("screen_clamp")
        if mod._marker_template then mod._marker_template.screen_clamp = mod.screen_clamp end
    elseif setting_id == "check_los" then
        mod.check_los = mod:get("check_los")
        if mod._marker_template then mod._marker_template.check_line_of_sight = mod.check_los end
    elseif setting_id == "disable_vanilla_boss_bars" then
        mod.disable_vanilla_boss_bars = mod:get("disable_vanilla_boss_bars") or false
    end
end

-- ------------------------------------------------------------------------------------
-- RBHB-compatible color resolver (defaults)
-- ------------------------------------------------------------------------------------
local COLOR_DH_HEX        = { 255, 202, 62, 255 }
local COLOR_CAPTAIN       = { 255, 66, 190, 66 }
local COLOR_TWINS         = { 255, 212, 212, 0 }
local COLOR_WEAKENED      = { 255, 255, 122, 0 }
local COLOR_OTHERS        = { 255, 255, 0, 0 } -- also our vanilla boss red for text1

-- UI-ish tints
local COLOR_GREEN_HEALTHY = { 255, 66, 190, 66 }   -- healthy green
local COLOR_BLOOD_RED     = { 255, 180, 40, 40 }   -- blood
local COLOR_FIRE_ORANGE   = { 255, 255, 140, 0 }   -- fire
local COLOR_WARP_PURPLE   = { 255, 170, 100, 255 } -- warp corruption purple

local function _rbhb_is_weakened(unit)
    local unit_data_ext = ScriptUnit.has_extension(unit, "unit_data_system")
    local breed = unit_data_ext and unit_data_ext:breed()
    if not breed or not breed.is_boss or breed.ignore_weakened_boss_name then
        return false
    end

    local health_ext = ScriptUnit.has_extension(unit, "health_system")
    if not health_ext then
        return false
    end

    local max_health = health_ext:max_health()
    local diff_mgr   = Managers and Managers.state and Managers.state.difficulty
    local base       = (diff_mgr and diff_mgr.get_minion_max_health) and
        math.floor(diff_mgr:get_minion_max_health(breed.name)) or nil

    if not base then
        return false
    end

    if max_health < base then
        return true
    end

    local havoc = Managers and Managers.state and Managers.state.havoc
    if havoc and havoc.is_havoc and havoc:is_havoc() and havoc.get_modifier_value then
        local mod_val = havoc:get_modifier_value("modify_monster_health")
        if mod_val then
            local multiplied = base + base * mod_val
            if max_health < multiplied then
                return true
            end
        end
    end

    return false
end

local function _rbhb_color_for_boss(unit)
    local unit_data_ext = ScriptUnit.has_extension(unit, "unit_data_system")
    local breed = unit_data_ext and unit_data_ext:breed()
    if not breed or not breed.is_boss then
        return COLOR_OTHERS
    end

    local name = breed.name
    if name == "chaos_daemonhost" then
        return COLOR_DH_HEX
    elseif name == "chaos_mutator_daemonhost" then
        return COLOR_DH_HEX
    elseif name == "cultist_captain" or name == "renegade_captain" then
        return COLOR_CAPTAIN
    elseif name == "renegade_twin_captain" or name == "renegade_twin_captain_two" then
        return COLOR_TWINS
    elseif _rbhb_is_weakened(unit) then
        return COLOR_WEAKENED
    else
        return COLOR_OTHERS
    end
end

-- Helper: try both possible system names for enemy toughness and return 0..1 (or nil)
local function _get_toughness_fraction(unit)
    if not unit or not ALIVE[unit] then return nil end
    local t_ext = ScriptUnit.has_extension(unit, "toughness_system")
        or ScriptUnit.has_extension(unit, "minion_toughness_system")
    if not t_ext then return nil end
    local ok, frac = pcall(function()
        if t_ext.current_toughness_percent then
            return t_ext:current_toughness_percent() -- 0..1
        end
        if t_ext.toughness_damage and t_ext._max_toughness then
            local dmg = t_ext:toughness_damage()
            local max = t_ext._max_toughness
            if max and max > 0 then return math.clamp(1 - (dmg or 0) / max, 0, 1) end
        end
        return nil
    end)
    if ok and frac then
        return math.clamp(frac, 0, 1)
    end
    return nil
end

-- ------------------------------------------------------------------------------------
-- Marker Template (vertical health + toughness bars, LOS fade + screen clamp)
-- + five text widgets to the right, stacked vertically
-- ------------------------------------------------------------------------------------
local UIWidget       = require("scripts/managers/ui/ui_widget")
local UIFontSettings = require("scripts/managers/ui/ui_font_settings")
local UIHudSettings  = require("scripts/settings/ui/ui_hud_settings")
local BuffTemplates  = require("scripts/settings/buff/buff_templates") -- for max_stacks clamp

local BAR_W          = 10
local BAR_H          = 120
local BAR_GAP_X      = 6
local TEXT_X_BASE    = BAR_W * 0.5 + 8
local LINE_H         = 24

-- debuff_indicator-style helpers
local function _get_stacks(buff_ext, buff_name) -- clamps to template max_stacks if defined
    local bt = BuffTemplates and BuffTemplates[buff_name]
    local max_stacks = bt and bt.max_stacks
    local stacks = (buff_ext and buff_ext.current_stacks and buff_ext:current_stacks(buff_name)) or 0
    if max_stacks and stacks > max_stacks then
        stacks = max_stacks
    end
    return stacks
end

-- Accept the scenegraph id provided by the World Markers system.
local function _create_vertical_health_widget(scenegraph_id)
    local s       = mod.world_marker_scale or 1.0
    local BW      = BAR_W * s
    local BH      = BAR_H * s
    local GAP     = BAR_GAP_X * s
    local TX      = TEXT_X_BASE * s
    local LH      = LINE_H * s

    -- stack from top of the bar downward (increasing Y goes down the screen)
    local y1      = -BH * 0.5 + 0
    local y2      = y1 + LH
    local y3      = y2 + LH
    local y4      = y3 + LH
    local y5      = y4 + LH

    -- X offset for the LEFT toughness bar:
    local TOUGH_X = -BW * 0.5 - (BW + GAP)

    local function _style(y, color)
        local st                     = table.clone(UIFontSettings.body_small)
        st.font_size                 = math.floor(24 * s + 0.5)
        st.drop_shadow               = true
        st.text_horizontal_alignment = "left"
        st.text_vertical_alignment   = "top"
        st.text_color                = color or { 255, 255, 255, 255 }
        st.default_text_color        = st.text_color
        st.offset                    = { TX, y, 3 }
        st.size                      = { 240 * s, LH }
        return st
    end

    return UIWidget.create_definition({
        -- =======================
        -- LEFT: TOUGHNESS BAR
        -- =======================
        {
            pass_type = "texture",
            style_id  = "tbg",
            value     = "content/ui/materials/backgrounds/default_square",
            style     = {
                size   = { BW, BH },
                color  = { 160, 0, 0, 0 },
                offset = { TOUGH_X, -BH * 0.5, 0 },
            },
        },
        {
            pass_type = "texture_uv",
            style_id  = "tghost",
            value     = "content/ui/materials/hud/backgrounds/boss_toughness_fill",
            style     = {
                size   = { BW, BH },
                offset = { TOUGH_X, -BH * 0.5, 1 },
                uvs    = { { 0, 0 }, { 1, 1 } },
                color  = { 25, 255, 255, 255 },
            },
        },
        {
            pass_type = "texture_uv",
            style_id  = "tfill",
            value     = "content/ui/materials/hud/backgrounds/boss_toughness_fill",
            style     = {
                size   = { BW, BH },
                offset = { TOUGH_X, -BH * 0.5, 2 },
                uvs    = { { 0, 0 }, { 1, 1 } },
                color  = table.clone(UIHudSettings.color_tint_secondary_1),
            },
        },

        -- =======================
        -- RIGHT: HEALTH BAR
        -- =======================
        {
            pass_type = "texture",
            style_id  = "bg",
            value     = "content/ui/materials/backgrounds/default_square",
            style     = {
                size   = { BW, BH },
                color  = { 160, 0, 0, 0 },
                offset = { -BW * 0.5, -BH * 0.5, 0 },
            },
        },
        {
            pass_type = "texture_uv",
            style_id  = "ghost",
            value     = "content/ui/materials/hud/backgrounds/boss_health_fill",
            style     = {
                size   = { BW, BH },
                offset = { -BW * 0.5, -BH * 0.5, 1 },
                uvs    = { { 0, 0 }, { 1, 1 } },
                color  = { 25, 255, 255, 255 },
            },
        },
        {
            pass_type = "texture_uv",
            style_id  = "fill",
            value     = "content/ui/materials/hud/backgrounds/boss_health_fill",
            style     = {
                size   = { BW, BH },
                offset = { -BW * 0.5, -BH * 0.5, 2 },
                uvs    = { { 0, 0 }, { 1, 1 } },
                color  = COLOR_OTHERS,
            },
        },

        -- Text (to the right of the right bar) — same logical order, scaled
        { pass_type = "text", value_id = "text3", style_id = "text3", style = _style(y1, COLOR_BLOOD_RED) },     -- Bleed
        { pass_type = "text", value_id = "text4", style_id = "text4", style = _style(y2, COLOR_FIRE_ORANGE) },   -- Burn
        { pass_type = "text", value_id = "text5", style_id = "text5", style = _style(y3, COLOR_WARP_PURPLE) },   -- Warp-fire
        { pass_type = "text", value_id = "text2", style_id = "text2", style = _style(y4, COLOR_GREEN_HEALTHY) }, -- Brittleness / Rending %
        (function()
            local s_style = _style(y5, { 255, 255, 0, 0 })                                                       -- Boss HP
            s_style.font_type = "trim_mono_bold"
            return { pass_type = "text", value_id = "text1", style_id = "text1", style = s_style }
        end)(),
    }, scenegraph_id or "screen")
end

local template = {}
template.name  = "moardots_vertical_health"
do
    local s           = mod.world_marker_scale or 1.0
    local BW          = BAR_W * s
    local BH          = BAR_H * s
    template.size     = { BW, BH }
    template.min_size = { BW, BH }
    template.max_size = { BW, BH }
end

-- Anchor on head so the marker appears above the boss’s head
template.unit_node                = "j_head" -- engine falls back to node 1 if missing.
template.position_offset          = { 0, 0, mod.offset_z }
template.max_distance             = mod.max_distance
template.screen_clamp             = mod.screen_clamp -- keep on screen when off-screen
template.check_line_of_sight      = mod.check_los    -- LOS raycast/fade via world-markers
template.remove_on_death_duration = 0.3

-- IMPORTANT: Darktide expects the *misspelled* method name below.
template.create_widget_defintion  = function(_, scenegraph_id)
    return _create_vertical_health_widget(scenegraph_id)
end

-- Small guard like Debuff Indicator: don't draw until the marker has distance.
template.on_enter_function        = function(_self, _ui_renderer, widget, marker)
    marker.draw            = false
    marker.update          = true

    -- Initial placeholder labels -> empty (no zeros/glyphs shown)
    local content          = widget.content
    content.text2          = ""
    content.text3          = ""
    content.text4          = ""
    content.text5          = ""
    content._ghost_frac    = nil -- health ghost initialize
    content._tghost_frac   = nil -- toughness ghost initialize
    content._labels_inited = true
end

-- Abbreviate numbers: floor to thousands, no decimals (e.g., 12k)
local function _format_k(n)
    n = math.max(0, math.floor(n)) -- safety
    if n >= 1000 then
        return string.format("%dk", math.floor(n / 1000))
    else
        return tostring(n)
    end
end

template.update_function = function(self, ui_renderer, widget, marker, t_template, dt, t)
    local s                            = mod.world_marker_scale or 1.0
    local BH                           = BAR_H * s

    local unit                         = marker.unit
    local style                        = widget.style
    local fill                         = style.fill
    local ghost                        = style.ghost
    local tfill                        = style.tfill
    local tghost                       = style.tghost
    local tbg                          = style.tbg
    local content                      = widget.content

    -- Determine health fraction and text
    local fraction, hp_str, current_hp = 1, "", nil
    local maxhp                        = nil
    if unit and ALIVE[unit] then
        local health_ext = ScriptUnit.has_extension(unit, "health_system")
        if health_ext then
            current_hp = health_ext:current_health()
            maxhp      = health_ext:max_health()
            fraction   = (maxhp and maxhp > 0) and math.clamp(current_hp / maxhp, 0, 1) or 0
            hp_str     = _format_k(current_hp or 0)
        else
            fraction = 0
        end
    else
        fraction = 0
    end

    -- VANISH immediately when HP hits 0 or the unit dies/missing health_ext
    if (not unit) or (not ALIVE[unit]) or (not current_hp) or (current_hp <= 0) or fraction <= 0 then
        marker.remove = true
        return
    end

    -- Boss HP (value_id text1)
    content.text1 = hp_str

    -- === Debuff Indicator parity: brittleness & DoT stacks (hide when zero) ===
    do
        -- Clear first so removed buffs don't leave stale text
        content.text2, content.text3, content.text4, content.text5 = "", "", "", ""

        local buff_ext = ScriptUnit.has_extension(unit, "buff_system")
        if buff_ext then
            -- brittleness / rending: aggregate multiplier -> percent, blank if 0
            local stat_buffs  = buff_ext.stat_buffs and buff_ext:stat_buffs() or nil
            local rmult       = stat_buffs and stat_buffs["rending_multiplier"] or 1
            local brittle_pct = 0
            if rmult and rmult > 1 then
                brittle_pct = (rmult - 1) * 100
            end
            local brittle_i = math.floor(brittle_pct + 0.5)
            if brittle_i > 0 then
                content.text2 = string.format("%d%%", brittle_i)
            end

            -- stacks (clamped to BuffTemplates[name].max_stacks); blank if 0
            local bleed = _get_stacks(buff_ext, "bleed") or 0
            local burn  = _get_stacks(buff_ext, "flamer_assault") or 0
            local warp  = _get_stacks(buff_ext, "warp_fire") or 0

            if bleed > 0 then content.text3 = tostring(bleed) .. " " end
            if burn > 0 then content.text4 = tostring(burn) .. " " end
            if warp > 0 then content.text5 = tostring(warp) .. " " end
        end
    end

    -- === HEALTH: Vertical fill & ghost (size crop anchored to bottom)
    local lerp_f   = math.min(dt * 12, 1)

    local cur_h    = (fill.size and fill.size[2]) or BH
    local tgt_h    = BH * fraction
    local new_h    = math.lerp(cur_h, tgt_h, lerp_f)
    fill.size[2]   = new_h
    fill.offset[2] = -BH * 0.5 + (BH - new_h)

    -- Ghost (instant on heal, lerp down otherwise)
    local gf       = content._ghost_frac
    if not gf then
        gf = fraction
    elseif gf < fraction then
        gf = fraction
    else
        gf = math.lerp(gf, fraction, math.min(dt * 3.0, 1))
    end
    content._ghost_frac = gf

    local g_cur_h       = (ghost.size and ghost.size[2]) or BH
    local g_tgt_h       = BH * gf
    local g_new_h       = math.lerp(g_cur_h, g_tgt_h, lerp_f * 0.75)
    ghost.size[2]       = g_new_h
    ghost.offset[2]     = -BH * 0.5 + (BH - g_new_h)

    -- Apply RBHB color per boss (includes weakened detection) to HEALTH
    fill.color          = _rbhb_color_for_boss(unit)

    -- === TOUGHNESS (left bar): vanilla color + ghost trail; hide if absent/zero
    do
        local tfrac    = _get_toughness_fraction(unit)
        local visible  = (tfrac ~= nil) and (tfrac > 0)
        local alpha_bg = visible and 160 or 0
        local alpha_fg = visible and 255 or 0

        if tbg then
            tbg.color[1] = alpha_bg
        end

        if tfill and tghost then
            if not tfrac then
                tfill.color[1]  = 0
                tghost.color[1] = 0
            else
                -- set toughness fill to vanilla UI tint (keep alpha separate)
                local c                                        = UIHudSettings.color_tint_secondary_1
                tfill.color[2], tfill.color[3], tfill.color[4] = c[2], c[3], c[4]
                tfill.color[1]                                 = alpha_fg
                tghost.color[1]                                = math.min(alpha_fg, 25)

                local t_lerp                                   = math.min(dt * 12, 1)
                local tc_h                                     = tfill.size[2]
                local tt_h                                     = BH * tfrac
                local tn_h                                     = math.lerp(tc_h, tt_h, t_lerp)
                tfill.size[2]                                  = tn_h
                tfill.offset[2]                                = -BH * 0.5 + (BH - tn_h)

                local tgf                                      = content._tghost_frac
                if not tgf then
                    tgf = tfrac
                elseif tgf < tfrac then
                    tgf = tfrac
                else
                    tgf = math.lerp(tgf, tfrac, math.min(dt * 3.0, 1))
                end
                content._tghost_frac = tgf

                local tgc_h          = tghost.size[2]
                local tgt_h2         = BH * tgf
                local tgn_h          = math.lerp(tgc_h, tgt_h2, t_lerp * 0.75)
                tghost.size[2]       = tgn_h
                tghost.offset[2]     = -BH * 0.5 + (BH - tgn_h)
            end
        end
    end

    -- Ignore LOS for damaged chaos_mutator_daemonhost
    local ignore_los = false
    do
        local unit_data_ext = ScriptUnit.has_extension(unit, "unit_data_system")
        local breed = unit_data_ext and unit_data_ext:breed()
        if breed and breed.name == "chaos_mutator_daemonhost" then
            if maxhp and current_hp and current_hp < maxhp then
                ignore_los = true
            end
        end
    end

    -- LOS fade (smooth toward occluded/visible) with override
    local prog  = content._los_prog or 0
    local speed = 10
    if ignore_los then
        prog                    = 0
        content._los_prog       = 0
        widget.alpha_multiplier = 1
    else
        if marker.raycast_initialized then
            if marker.raycast_result == true then -- occluded
                prog = math.min(prog + dt * speed, 1)
            else                                  -- visible
                prog = math.max(prog - dt * speed, 0)
            end
        end
        content._los_prog       = prog
        widget.alpha_multiplier = 1 - prog
    end

    -- Flip draw on once the system has computed distance (marker fully init'd)
    if content.distance ~= nil then
        marker.draw = true
    end
end

mod._marker_template     = template

-- ------------------------------------------------------------------------------------
-- 100px clamp margins (normalized): set at init + keep fresh each update
-- ------------------------------------------------------------------------------------
local function _normalized_100px_margins()
    local w = RESOLUTION_LOOKUP.width or RESOLUTION_LOOKUP.res_w or 1920
    local h = RESOLUTION_LOOKUP.height or RESOLUTION_LOOKUP.res_h or 1080
    local px = 100
    return {
        left  = px / w,
        right = px / w,
        up    = px / h,
        down  = px / h,
    }
end

-- ------------------------------------------------------------------------------------
-- Register our world-marker template + robust late-register in update
-- ------------------------------------------------------------------------------------
mod:hook_safe("HudElementWorldMarkers", "init", function(self, parent, draw_layer, start_scale, definitions)
    self._marker_templates[template.name] = template
    -- apply normalized 100px screen margins immediately
    self._marker_templates[template.name].screen_margins = _normalized_100px_margins()
    mod._world_markers_ready = true

    -- Flush queued units (if still alive)
    for unit, _ in pairs(mod._pending_boss_units) do
        if ALIVE[unit] then
            Managers.event:trigger("add_world_marker_unit", template.name, unit)
        end
        mod._pending_boss_units[unit] = nil
    end
end)

-- Also guarantee the template exists every frame, even if something reset the table,
-- and refresh margins each frame so resolution/scale changes are respected.
mod:hook("HudElementWorldMarkers", "update", function(func, self, ...)
    if self._marker_templates and not self._marker_templates[template.name] then
        self._marker_templates[template.name] = template
    end
    if self._marker_templates and self._marker_templates[template.name] then
        self._marker_templates[template.name].screen_margins = _normalized_100px_margins()
    end
    return func(self, ...)
end)

-- ------------------------------------------------------------------------------------
-- Attach to bosses only (breed.is_boss), queueing if HUD not ready yet
-- ------------------------------------------------------------------------------------
local function _maybe_add_marker_for_boss(_self, _ctx, unit, ...)
    if not ALIVE[unit] then return end
    local unit_data_ext = ScriptUnit.has_extension(unit, "unit_data_system")
    local breed = unit_data_ext and unit_data_ext:breed()
    if not breed or not breed.is_boss then
        return
    end

    if mod._world_markers_ready then
        Managers.event:trigger("add_world_marker_unit", template.name, unit)
    else
        -- Queue until HudElementWorldMarkers:init runs
        mod._pending_boss_units[unit] = true
    end
end

mod:hook_safe("HealthExtension", "init", function(self, ctx, unit, init_data, game_object_data)
    _maybe_add_marker_for_boss(self, ctx, unit, init_data, game_object_data)
end)

mod:hook_safe("HuskHealthExtension", "init", function(self, ctx, unit, init_data, game_session, game_object_id, owner_id)
    _maybe_add_marker_for_boss(self, ctx, unit, init_data, game_session, game_object_id, owner_id)
end)

-- ------------------------------------------------------------------------------------
-- Hide vanilla boss bars without breaking upstream logic
-- ------------------------------------------------------------------------------------
mod:hook(CLASS.HudElementBossHealth, "update", function(func, self, ...)
    -- Always run vanilla update so its state/events keep working.
    local ret = func(self, ...)

    if mod.disable_vanilla_boss_bars then
        -- Zero alpha on any widgets it manages.
        if self._widgets then
            for _, w in pairs(self._widgets) do
                if w then w.alpha_multiplier = 0 end
            end
        end
        if self._widgets_by_name then
            for _, w in pairs(self._widgets_by_name) do
                if w then w.alpha_multiplier = 0 end
            end
        end
        -- Also zero the element-level alpha if present.
        if self._alpha_multiplier ~= nil then
            self._alpha_multiplier = 0
        end
    end

    return ret
end)

mod:hook(CLASS.HudElementBossHealth, "draw", function(func, self, ...)
    if mod.disable_vanilla_boss_bars then
        return -- hide vanilla boss bars completely
    end
    return func(self, ...)
end)

-- ====================================================================================
-- Unconditional muting of skull-shaped unit-threat world markers
-- ====================================================================================

-- Post-process a widget definition to hide skull icons and realign text
local function _mute_threat_skulls(widget_def)
    if not widget_def or not widget_def.style then return widget_def end
    local style = widget_def.style

    -- Hide the common skull icon styles
    local icon_keys = { "icon", "entry_icon_1", "entry_icon_2" }
    for _, key in ipairs(icon_keys) do
        local s = style[key]
        if s then
            if s.size then s.size[1], s.size[2] = 0, 0 end
            if s.default_size then s.default_size[1], s.default_size[2] = 0, 0 end
            if s.color then s.color[1] = 0 end
            s.visible = false
        end
    end

    -- Nudge any text back to a neutral baseline if templates had Y offsets for the icon
    for key, s in pairs(style) do
        if type(key) == "string" and key:find("text") then
            if s.offset and s.offset[2] then s.offset[2] = 0 end
            if s.default_offset and s.default_offset[2] then s.default_offset[2] = 0 end
        end
    end

    return widget_def
end

-- Wrap a world marker template's create_widget_defintion to apply our muting
local function _wrap_threat_template(module_tbl)
    if not module_tbl then return end

    local orig = module_tbl.create_widget_defintion or module_tbl.create_widget_definition
    if not orig then return end

    module_tbl.create_widget_defintion = function(...)
        local def = orig(...)
        return _mute_threat_skulls(def)
    end
    -- keep both spellings consistent just in case
    module_tbl.create_widget_definition = module_tbl.create_widget_defintion
end

-- Hook the three threat templates and mute their skulls
mod:hook_require("scripts/ui/hud/elements/world_markers/templates/world_marker_template_unit_threat",
    function(module_tbl)
        _wrap_threat_template(module_tbl)
    end)

mod:hook_require("scripts/ui/hud/elements/world_markers/templates/world_marker_template_unit_threat_veteran",
    function(module_tbl)
        _wrap_threat_template(module_tbl)
    end)

mod:hook_require("scripts/ui/hud/elements/world_markers/templates/world_marker_template_unit_threat_adamant",
    function(module_tbl)
        _wrap_threat_template(module_tbl)
    end)

-- BetterLoadouts.lua

local mod = get_mod("BetterLoadouts")
if not mod then return end

-- ---- Settings cache (once at init) + centralized on_setting_changed ----------
mod.preset_limit = mod:get("preset_limit") or 28

-- Forward declare (so on_setting_changed can call it even though we define it later)
local _apply_limit_to_settings

function mod.on_setting_changed(setting_id)
    if setting_id == "preset_limit" then
        mod.preset_limit = mod:get("preset_limit") or 28
        _apply_limit_to_settings()
    end
end

-- -----------------------------------------------------------------------------

-- Detect DSMI once (for compatibility choices below)
local HAS_DSMI = (get_mod and get_mod("DistinctSideMissionIcons")) ~= nil

-- Preload class so we can define a shim before DSMI tries to hook it
pcall(require, "scripts/ui/views/mission_board_view/mission_board_view")

-- Compatibility shim for older mods expecting MissionBoardView._populate_mission_widget
do
    if HAS_DSMI then
        local MBV = rawget(_G, "CLASS") and CLASS.MissionBoardView
        if MBV and MBV._populate_mission_widget == nil and MBV._create_mission_widget_from_mission then
            function MBV:_populate_mission_widget(mission, blueprint_name, slot, ...)
                return self:_create_mission_widget_from_mission(mission, blueprint_name, slot)
            end

            -- mod:echo("[BetterLoadouts] DSMI shim active for MissionBoardView._populate_mission_widget")
        end
    end
end

local ProfileUtils = require("scripts/utilities/profile_utils")
local UISoundEvents = require("scripts/settings/ui/ui_sound_events")
local ButtonPassTemplates = require("scripts/ui/pass_templates/button_pass_templates")
local ViewElementProfilePresetsSettings = require(
    "scripts/ui/view_elements/view_element_profile_presets/view_element_profile_presets_settings")
local MainMenuViewSettings = require("scripts/ui/views/main_menu_view/main_menu_view_settings")

require("scripts/foundation/utilities/math")
require("scripts/foundation/utilities/table")

-- >>> The classic explicit assignment is back, now based on the cached setting.
--     This guarantees the cap applies even if the settings table isn't on _G.
ViewElementProfilePresetsSettings.max_profile_presets = mod.preset_limit or 28

-- Helper sets BOTH the module table and the (optional) global symbol
function _apply_limit_to_settings()
    local cap = mod.preset_limit or 28

    -- Always set the module table we required above
    if ViewElementProfilePresetsSettings then
        ViewElementProfilePresetsSettings.max_profile_presets = cap
    end

    -- Also set the global if it exists (some builds/mods look there)
    local S = rawget(_G, "ViewElementProfilePresetsSettings")
    if S then
        S.max_profile_presets = cap
    end
end

-- Apply current limit to engine settings right away (after require + explicit set)
_apply_limit_to_settings()

-- Preload icon packages when views that host the Presets element open (DSMI pattern).
mod:hook_safe("UIManager", "load_view", function(self, view_name, reference_name)
    local pm = Managers.package
    if not pm then return end

    local function ensure(pkg)
        if pm:has_loaded(pkg) or pm:is_loading(pkg) then return end
        pcall(function()
            pm:load(pkg, reference_name, nil) -- tie lifetime to the opening view
        end)
    end

    if view_name == "main_menu_view"
        or view_name == "inventory_view"
        or view_name == "masteries_overview_view"
        or view_name == "cosmetics_vendor_view"
    then
        ensure("packages/ui/hud/player_weapon/player_weapon")
        ensure("packages/ui/views/mission_board_view/mission_board_view")
        ensure("packages/ui/views/inventory_view/inventory_view")
        ensure("packages/ui/views/masteries_overview_view/masteries_overview_view")
        ensure("packages/ui/views/cosmetics_vendor_view/cosmetics_vendor_view")
        ensure("packages/ui/hud/interaction_hud/interaction_hud")
        ensure("packages/ui/hud/interaction/interaction")
    end
end)

local s_lower, s_sub, s_format = string.lower, string.sub, string.format
local t_clear = table.clear
local t_clear_array = table.clear_array
local t_append = table.append
local m_min, m_max, m_floor, m_ceil = math.min, math.max, math.floor, math.ceil

-- Layout constants per mode (28 vs 200)
local function _layout()
    if (mod.preset_limit or 28) == 200 then
        -- Compact grid (fork style): 10 columns × 20 rows = 200
        return {
            BAR_TOP_Y     = 50,
            BUTTON_WIDTH  = 29,
            BUTTON_HEIGHT = 43,
            BUTTON_GAP    = 0,
            TOP_PAD       = 23,
            BOTTOM_PAD    = 20,
            COLUMN_GAP    = 0,
            ROWS_PER_COL  = 20,
            MAX_COLUMNS   = 10,
            SAFE_GAP      = 40, -- tooltip gap
        }
    end
    -- Classic vertical bar: 2 columns × 14 rows = 28 (original BetterLoadouts spacing)
    return {
        BAR_TOP_Y     = 94,
        BUTTON_WIDTH  = 44,
        BUTTON_HEIGHT = 58,
        BUTTON_GAP    = 6,
        TOP_PAD       = 48,
        BOTTOM_PAD    = 45,
        COLUMN_GAP    = 12,
        ROWS_PER_COL  = 14,
        MAX_COLUMNS   = 2,
        SAFE_GAP      = 40,
    }
end

-- UTF-8 encoder (drop-in from PrivateCharMap, credit to deluxghost)
local bytemarkers = { { 0x7FF, 192 }, { 0xFFFF, 224 }, { 0x1FFFFF, 240 } }
local function utf8(decimal)
    if decimal < 128 then return string.char(decimal) end
    local charbytes = {}
    for bytes, vals in ipairs(bytemarkers) do
        if decimal <= vals[1] then
            for b = bytes + 1, 2, -1 do
                local rem = decimal % 64
                decimal = (decimal - rem) / 64
                charbytes[b] = string.char(128 + rem)
            end
            charbytes[1] = string.char(vals[2] + decimal)
            break
        end
    end
    return table.concat(charbytes)
end

-- =========================
-- Private preset-icons pool
-- =========================

-- Extra Unicode choices (private use + requested)
local UNICODE_EXTRA_CODES = {
    0xE000, 0xE001, 0xE002, 0xE003, 0xE004, 0xE005, 0xE006, 0xE007,
    0xE01F, 0xE021, 0xE026, 0xE029, 0xE02E, 0xE041, 0xE042, 0xE045,
    0xE046, 0xE049, 0xE04D, 0xE04F, 0xE051, 0xE107, 0xE108, 0xE109,
    0xE10A, 0xE010, 0xE011, 0xE012, 0xE013, 0xE014, 0xE015, 0xE016, 0xE017, 0xE018, 0xE019
}

-- Private pool (key -> material), and ordered keys list for default cycling
local PRIVATE_ICON_LOOKUP = {}
local PRIVATE_ICON_KEYS   = {}

local function _register_private(list)
    for i = 1, #list do
        local key = list[i]
        if key and not PRIVATE_ICON_LOOKUP[key] then
            -- convention: key == material path (for our custom entries)
            PRIVATE_ICON_LOOKUP[key] = key
            PRIVATE_ICON_KEYS[#PRIVATE_ICON_KEYS + 1] = key
        end
    end
end

-- Seed private pool with VANILLA icons first (preserve vanilla order),
-- then append our custom material keys (deduped).
local function _seed_private_from_vanilla_then_custom()
    local S   = ViewElementProfilePresetsSettings
    local ref = S and S.optional_preset_icon_reference_keys or {}
    local lu  = S and S.optional_preset_icons_lookup or {}

    -- 1) Vanilla: copy "icon_01" .. "icon_25" in the order defined by ref
    for i = 1, #ref do
        local vk   = ref[i]
        local vmat = lu[vk]
        if vk and vmat and not PRIVATE_ICON_LOOKUP[vk] then
            PRIVATE_ICON_LOOKUP[vk] = vmat
            PRIVATE_ICON_KEYS[#PRIVATE_ICON_KEYS + 1] = vk
        end
    end

    -- 2) Custom: append our extra material icons (will be listed after vanilla)
    _register_private({
        "content/ui/materials/icons/item_types/ranged_weapons",
        "content/ui/materials/icons/circumstances/assault_01",
        "content/ui/materials/icons/item_types/weapons",
        "content/ui/materials/icons/item_types/melee_weapons",
        "content/ui/materials/hud/interactions/icons/grenade",
        "content/ui/materials/icons/circumstances/hunting_grounds_01",
        "content/ui/materials/icons/circumstances/ventilation_purge_01",
        "content/ui/materials/icons/circumstances/nurgle_manifestation_01",

        -- previously delayed (DSMI-overlap) — now private only
        -- include both path variants seen across builds
        -- "content/ui/materials/pocketables/hud/scripture",
        "content/ui/materials/icons/pocketables/hud/scripture",
        -- "content/ui/materials/pocketables/hud/corrupted_auspex_scanner",
        "content/ui/materials/icons/pocketables/hud/corrupted_auspex_scanner",
    })
end

-- Perform the seeding now (we already required ViewElementProfilePresetsSettings above)
_seed_private_from_vanilla_then_custom()

-- Main Menu: keep ≥8 characters
if MainMenuViewSettings then
    MainMenuViewSettings.max_num_characters = math.max(MainMenuViewSettings.max_num_characters or 0, 8)
end

-- No more global pool registration

mod:hook_require(
    "scripts/ui/view_elements/view_element_profile_presets/view_element_profile_presets_definitions",
    function(defs)
        -- (No re-ensuring of global icons; we now use our private pool exclusively)

        local sg = defs and defs.scenegraph_definition
        if sg then
            -- Loadout bar node (runtime size is updated later)
            if sg.profile_preset_button_panel then
                sg.profile_preset_button_panel.horizontal_alignment = "right"
                sg.profile_preset_button_panel.vertical_alignment   = "top"
                sg.profile_preset_button_panel.size                 = { 56, 524 }
                local pos                                           = sg.profile_preset_button_panel.position
                if pos then
                    pos[1] = 0
                    pos[2] = 94
                    pos[3] = pos[3] or 100
                else
                    sg.profile_preset_button_panel.position = { 0, 94, 100 }
                end
            end

            -- "+" button
            if sg.profile_preset_add_button then
                sg.profile_preset_add_button.horizontal_alignment = "center"
                sg.profile_preset_add_button.vertical_alignment   = "top"
                sg.profile_preset_add_button.size                 = { 44, 44 }
                sg.profile_preset_add_button.position             = { 0, 0, 1 }
            end

            -- Button list pivot: start under +
            if sg.profile_preset_button_pivot then
                sg.profile_preset_button_pivot.horizontal_alignment = "right"
                sg.profile_preset_button_pivot.vertical_alignment   = "top"
                sg.profile_preset_button_pivot.position             = { 0, 48, 1 }
            end

            -- Tooltip container & grid (baseline; runtime resizes)
            if sg.profile_preset_tooltip then
                sg.profile_preset_tooltip.size = { 265, 460 }
            end
            if sg.profile_preset_tooltip_grid then
                sg.profile_preset_tooltip_grid.size = { 225, 1 }
                sg.profile_preset_tooltip_grid.horizontal_alignment = "center"
                sg.profile_preset_tooltip_grid.position[1] = 0
            end
        end

        -- Hide background graphic for the vertical bar
        local panel_def = defs and defs.widget_definitions and defs.widget_definitions.profile_preset_button_panel
        if panel_def and panel_def.passes then
            panel_def.passes = {}
        end

        -- + icon tweaks (remove stamina_glow pulse, unify colors/size)
        local add_def = defs and defs.widget_definitions and defs.widget_definitions.profile_preset_add_button
        if add_def and add_def.passes then
            for i = #add_def.passes, 1, -1 do
                local p = add_def.passes[i]
                if p and p.pass_type == "texture" and p.value == "content/ui/materials/hud/stamina_glow" then
                    table.remove(add_def.passes, i)
                end
            end
            local list = add_def.passes
            for i = 1, (list and #list or 0) do
                local pass = list[i]
                if pass.pass_type == "texture"
                    and (pass.value == "content/ui/materials/icons/presets/preset_new" or pass.value_id == "texture") then
                    pass.style                = pass.style or {}
                    pass.style.color          = { 255, 255, 255, 255 }
                    pass.style.default_color  = { 255, 255, 255, 255 }
                    pass.style.hover_color    = { 255, 255, 255, 255 }
                    pass.style.disabled_color = { 200, 200, 200, 255 }
                    pass.style.size           = { 44, 44 }
                end
            end
        end

        -- Inject unicode icons as text tiles
        local blueprints = defs and defs.profile_preset_grid_blueprints

        local DISABLE_GRID_HIGHLIGHT = true
        local function _vp_silence_highlight(bp)
            if not (DISABLE_GRID_HIGHLIGHT and bp and bp.pass_template) then return end
            local list = bp.pass_template
            for i = 1, (list and #list or 0) do
                local p = list[i]
                if p.value == "content/ui/materials/frames/inner_shadow_thin" then
                    p.visibility_function = function() return false end
                end
                if p.change_function then
                    p.change_function = nil
                end
                if p.style then
                    local base = p.style.default_color or p.style.color
                    if base then
                        p.style.color = base
                        p.style.default_color = base
                        p.style.hover_color = base
                        p.style.selected_color = base
                        p.style.disabled_color = base
                    end
                end
            end
        end

        _vp_silence_highlight(blueprints and blueprints.icon)
        if blueprints and not blueprints.unicode_icon then
            blueprints.unicode_icon = {
                size = { 45, 45 },
                pass_template = {
                    { content_id = "hotspot", pass_type = "hotspot",               content = { on_hover_sound = UISoundEvents.default_mouse_hover, on_pressed_sound = UISoundEvents.default_click } },
                    { pass_type = "rect",     style = { color = { 100, 0, 0, 0 } } },
                    {
                        pass_type = "texture",
                        value = "content/ui/materials/frames/inner_shadow_thin",
                        style = { scale_to_material = true, color = Color.terminal_corner_selected(nil, true), offset = { 0, 0, 1 } },
                        visibility_function = function(content)
                            if content.force_glow or content.equipped or (content.hotspot and content.hotspot.is_selected) then
                                return true
                            end
                            local ik = content.icon_key or (content.element and content.element.icon_key)
                            local ck = content.current_key or (content.element and content.element.current_key)
                            if type(ik) == "string" then ik = s_lower(ik) end
                            if type(ck) == "string" then ck = s_lower(ck) end
                            return (ik ~= nil and ck ~= nil and ik == ck)
                        end
                    },
                    { pass_type = "texture", style_id = "frame",                                   value = "content/ui/materials/frames/frame_tile_2px",                                                                                                                                                    style = { horizontal_alignment = "center", vertical_alignment = "center", offset = { 0, 0, 6 }, color = Color.terminal_frame(nil, true), default_color = Color.terminal_frame(nil, true), selected_color = Color.terminal_frame_selected(nil, true), hover_color = Color.terminal_frame_hover(nil, true) },     change_function = ButtonPassTemplates.default_button_hover_change_function },
                    { pass_type = "texture", style_id = "corner",                                  value = "content/ui/materials/frames/frame_corner_2px",                                                                                                                                                  style = { horizontal_alignment = "center", vertical_alignment = "center", offset = { 0, 0, 7 }, color = Color.terminal_corner(nil, true), default_color = Color.terminal_corner(nil, true), selected_color = Color.terminal_corner_selected(nil, true), hover_color = Color.terminal_corner_hover(nil, true) }, change_function = ButtonPassTemplates.default_button_hover_change_function },
                    { pass_type = "texture", value = "content/ui/materials/frames/frame_tile_1px", style = { color = { 255, 0, 0, 0 }, offset = { 0, 0, 3 } } },
                    { pass_type = "text",    value_id = "text",                                    style = { font_size = 28, font_type = "proxima_nova_bold", text_horizontal_alignment = "center", text_vertical_alignment = "center", offset = { 0, 0, 2 }, text_color = Color.terminal_icon(255, true) } },
                },
                -- Accept either a function OR a callback-name string (prevents crash)
                init = function(parent, widget, element, on_left_click)
                    local content       = widget.content
                    content.element     = element
                    content.text        = element.text or "?"
                    content.icon_key    = element.icon_key
                    content.current_key = element.current_key

                    local hotspot       = content.hotspot
                    if type(on_left_click) == "function" then
                        hotspot.pressed_callback = function()
                            on_left_click(widget, element)
                        end
                    elseif type(on_left_click) == "string" then
                        hotspot.pressed_callback = callback(parent, on_left_click, widget, element)
                    else
                        hotspot.pressed_callback = nil
                    end
                end,
                update = function(parent, widget)
                    local c  = widget and widget.content
                    local el = c and c.element
                    if not el or el.widget_type ~= "unicode_icon" then return end

                    c.icon_key = c.icon_key or (el and el.icon_key)

                    if not c.current_key then
                        local idx        = parent._active_customize_preset_index
                        local cached_idx = parent._vp_cached_idx
                        local cached_key = parent._vp_cached_current_key
                        if idx and cached_idx == idx and cached_key ~= nil then
                            c.current_key = cached_key
                        elseif idx then
                            local pid                     = parent:_get_profile_preset_id_by_widget_index(idx)
                            local pp                      = ProfileUtils.get_profile_preset(pid)
                            local key                     = pp and pp.custom_icon_key
                            parent._vp_cached_idx         = idx
                            parent._vp_cached_current_key = key
                            if key then c.current_key = key end
                        end
                    end

                    local ik, ck = c.icon_key, c.current_key
                    if type(ik) == "string" and type(ck) == "string" and s_lower(ik) == s_lower(ck) then
                        c.force_glow = true
                        c.equipped   = true
                        if c.hotspot then c.hotspot.is_selected = true end
                    end
                end,
            }
        end
        _vp_silence_highlight(blueprints and blueprints.unicode_icon)

        -- Preset buttons can draw unicode glyphs
        local ppb = defs and defs.profile_preset_button
        if ppb and ppb.passes then
            ppb.style = ppb.style or {}
            ppb.style.unicode = ppb.style.unicode or {
                font_size                 = 24,
                font_type                 = "proxima_nova_bold",
                text_horizontal_alignment = "center",
                text_vertical_alignment   = "center",
                offset                    = { 0, 4, 3 },
                text_color                = Color.terminal_icon(255, true),
            }

            local has_text = false
            for i = 1, #ppb.passes do
                local pass = ppb.passes[i]
                if pass.value_id == "icon" then
                    local prev_vis = pass.visibility_function
                    pass.visibility_function = function(content, style)
                        if content.unicode ~= nil and content.unicode ~= "" then return false end
                        return prev_vis and prev_vis(content, style) or true
                    end
                elseif pass.pass_type == "text" and pass.value_id == "unicode" then
                    has_text = true
                end
            end
            if not has_text then
                table.insert(ppb.passes, {
                    pass_type           = "text",
                    value_id            = "unicode",
                    style_id            = "unicode",
                    visibility_function = function(content)
                        return content.unicode ~= nil and content.unicode ~= ""
                    end,
                })
            end
        end

        -- Silence icon glow/hover on the unicode blueprint too
        local blueprints2 = defs and defs.profile_preset_grid_blueprints
        local unicode_bp  = blueprints2 and blueprints2.unicode_icon
        if unicode_bp then
            -- already handled via _vp_silence_highlight above
        end
    end
)

-- small helper to nudge the ViewElementGrid scrollbar on the tooltip grid
local function _nudge_grid_scrollbar(grid_obj, dx)
    if not grid_obj or not grid_obj._ui_scenegraph then return end
    local names = { "grid_scrollbar", "scrollbar" } -- try common ids
    for i = 1, #names do
        local id   = names[i]
        local node = grid_obj._ui_scenegraph[id]
        if node and node.position then
            local x = (node.position[1] or 0) + (dx or 0)
            local y = node.position[2] or 0
            local z = node.position[3] or 13
            if grid_obj._set_scenegraph_position then
                grid_obj:_set_scenegraph_position(id, x, y, z)
            elseif grid_obj._ui_scenegraph and grid_obj._ui_scenegraph[id] then
                grid_obj._ui_scenegraph[id].position[1] = x
                grid_obj._ui_scenegraph[id].position[2] = y
                grid_obj._ui_scenegraph[id].position[3] = z
            end
            if grid_obj._force_update_scenegraph then
                grid_obj:_force_update_scenegraph()
            end
            return true
        end
    end
end

mod:hook(CLASS.ViewElementProfilePresets, "_setup_preset_buttons", function(func, self)
    -- Enforce the current cap for this session
    _apply_limit_to_settings()

    local existing = self._profile_buttons_widgets
    if existing then
        for i = 1, #existing do
            local w = existing[i]
            if w and w.name then self:_unregister_widget_name(w.name) end
        end
        t_clear(existing)
    else
        existing = {}
    end

    local L             = _layout()
    local BAR_TOP_Y     = L.BAR_TOP_Y
    local BUTTON_WIDTH  = L.BUTTON_WIDTH
    local BUTTON_HEIGHT = L.BUTTON_HEIGHT
    local BUTTON_GAP    = L.BUTTON_GAP
    local TOP_PAD       = L.TOP_PAD
    local BOTTOM_PAD    = L.BOTTOM_PAD
    local COLUMN_GAP    = L.COLUMN_GAP
    local ROWS_PER_COL  = L.ROWS_PER_COL
    local MAX_COLUMNS   = L.MAX_COLUMNS

    local defs          = self._definitions
    local blueprint     = defs and defs.profile_preset_button
    local active_id     = ProfileUtils.get_active_profile_preset_id()
    local presets       = ProfileUtils.get_profile_presets()

    local count_raw     = (presets and #presets) or 0
    local capacity      = ROWS_PER_COL * MAX_COLUMNS
    local count         = m_min(count_raw, capacity)

    -- Use our PRIVATE pool for default cycling (vanilla first, then custom)
    local ref_keys      = PRIVATE_ICON_KEYS
    local icons_lu      = PRIVATE_ICON_LOOKUP
    local ref_keys_len  = #ref_keys

    local num_cols      = m_min(m_ceil(count / ROWS_PER_COL), MAX_COLUMNS)
    if num_cols < 1 then num_cols = 1 end
    local max_rows = m_min(count, ROWS_PER_COL)

    for i = 1, count do
        local p                   = presets[i]
        local pid                 = p and p.id
        local cky                 = p and p.custom_icon_key

        local w                   = self:_create_widget("profile_button_" .. i, blueprint)
        existing[i]               = w

        local col                 = m_floor((i - 1) / ROWS_PER_COL) + 1 -- 1..num_cols
        local row                 = ((i - 1) % ROWS_PER_COL) + 1        -- 1..ROWS_PER_COL

        local off                 = w.offset
        off[1]                    = -(col - 1) * (BUTTON_WIDTH + COLUMN_GAP)
        off[2]                    = (row - 1) * (BUTTON_HEIGHT + BUTTON_GAP)

        local content             = w.content
        local hs                  = content.hotspot
        hs.pressed_callback       = callback(self, "on_profile_preset_index_change", i)
        hs.right_pressed_callback = callback(self, "on_profile_preset_index_customize", i)

        local selected            = (pid == active_id)
        if selected then self._active_profile_preset_id = pid end
        hs.is_selected   = selected

        local def_idx    = math.index_wrapper(i, ref_keys_len)
        local def_key    = ref_keys[def_idx]
        local is_unicode = type(cky) == "string" and s_sub(cky, 1, 8) == "unicode:"
        if is_unicode then
            local hex       = s_sub(cky, 9)
            local cp        = tonumber(hex, 16)
            content.unicode = cp and utf8(cp) or "?"
            content.icon    = nil
            if w.style and w.style.icon and w.style.icon.color then
                w.style.icon.color[1] = 0
            end
        else
            -- Prefer PRIVATE lookup, but fall back to treating custom_icon_key as a direct material path.
            local icon      = (cky and icons_lu[cky]) or icons_lu[def_key] or
                (type(cky) == "string" and cky or nil)
            content.icon    = icon
            content.unicode = nil
            if w.style and w.style.icon and w.style.icon.color then
                w.style.icon.color[1] = icon and 255 or 0
            end
        end
        content.profile_preset_id = pid
    end

    self._profile_buttons_widgets = existing

    local function col_height(n)
        if n <= 0 then return 0 end
        return n * BUTTON_HEIGHT + (n - 1) * BUTTON_GAP
    end

    local panel_height = TOP_PAD + col_height(max_rows) + BOTTOM_PAD
    local panel_width  = BUTTON_WIDTH * num_cols + COLUMN_GAP * (num_cols - 1)

    self:_set_scenegraph_size("profile_preset_button_panel", panel_width, panel_height)
    self:_set_scenegraph_position("profile_preset_button_panel", 0, BAR_TOP_Y, 100)

    -- === LoadoutNames integration: shift LN widget left, out of the bars ===
    local ln = get_mod and get_mod("LoadoutNames")
    if ln then
        local sgN = self._ui_scenegraph
        if sgN then
            local SAFE_GAP = 16
            local shift    = math.floor((panel_width + SAFE_GAP) * 0.5)

            local tbox     = sgN.loadout_name_tbox_area
            local tip      = sgN.loadout_name_tooltip_area

            if tbox and tbox.position then
                mod._ln_base_x_tbox = mod._ln_base_x_tbox or tbox.position[1] or -75
                self:_set_scenegraph_position("loadout_name_tbox_area", mod._ln_base_x_tbox - shift,
                    tbox.position[2] or -360, tbox.position[3] or 0)
            end
            if tip and tip.position then
                mod._ln_base_x_tip = mod._ln_base_x_tip or tip.position[1] or -75
                self:_set_scenegraph_position("loadout_name_tooltip_area", mod._ln_base_x_tip - shift,
                    tip.position[2] or 50, tip.position[3] or 50)
            end
        end
    end

    self:_force_update_scenegraph()
    self:_sync_profile_buttons_items_status()
end)

mod:hook(CLASS.ViewElementProfilePresets, "_present_tooltip_grid_layout", function(func, self, layout)
    local L           = _layout()

    local ty, tz      = 0, 1
    local tooltip_def = self._definitions and self._definitions.scenegraph_definition and
        self._definitions.scenegraph_definition.profile_preset_tooltip
    if tooltip_def and tooltip_def.position then
        ty = tooltip_def.position[2] or 0
        tz = tooltip_def.position[3] or 1
    end

    local panel_node = self._ui_scenegraph and self._ui_scenegraph.profile_preset_button_panel
    -- Prefer the actual panel width; fallback is harmless (node is normally present)
    local panel_w = (panel_node and panel_node.size and panel_node.size[1])
        or (L.BUTTON_WIDTH * 2 + L.COLUMN_GAP)
    local x = -(panel_w + (L.SAFE_GAP or 40))

    -- If LoadoutNames is installed, move our tooltip panel + grid DOWN to clear it
    local ln = get_mod and get_mod("LoadoutNames")
    if ln then
        local sgN = self._ui_scenegraph
        local function bottom(n)
            if not (n and n.position and n.size) then return nil end
            return (n.position[2] or 0) + (n.size[2] or 0)
        end
        local b1 = sgN and bottom(sgN.loadout_name_tbox_area)
        local b2 = sgN and bottom(sgN.loadout_name_tooltip_area)
        local ln_bottom = math.max(b1 or -math.huge, b2 or -math.huge)
        if ln_bottom > -math.huge then
            local GAP_Y = 16
            ty = math.max(ty, ln_bottom + GAP_Y)
        end
    end

    self:_set_scenegraph_position("profile_preset_tooltip", x + 12, ty, tz)
    self:_force_update_scenegraph()

    -- Build a fresh layout from the PRIVATE pool (vanilla first, then custom),
    -- but keep the delete button (if present) from the original layout.
    local icons, delete_entry = self._vp_icons or (Script and Script.new_array and Script.new_array(64)) or {}, nil
    t_clear_array(icons, #icons)
    self._vp_icons = icons

    for i = 1, #layout do
        local e = layout[i]
        if e.delete_button or e.widget_type == "dynamic_button" then
            delete_entry = e
        end
    end

    -- Add private icons (order of PRIVATE_ICON_KEYS already has vanilla first)
    for i = 1, #PRIVATE_ICON_KEYS do
        local key = PRIVATE_ICON_KEYS[i]
        local mat = PRIVATE_ICON_LOOKUP[key]
        if mat then
            icons[#icons + 1] = { widget_type = "icon", icon_key = key, icon = mat }
        end
    end

    -- Add extra unicode + any global codes
    local function make_unicode(cp)
        local key = s_format("unicode:%X", cp)
        return { widget_type = "unicode_icon", text = utf8(cp), icon_key = key }
    end
    for i = 1, #UNICODE_EXTRA_CODES do
        icons[#icons + 1] = make_unicode(UNICODE_EXTRA_CODES[i])
    end
    local G = _G.UNICODE_PRESET_CODES
    if G then
        for i = 1, #G do
            icons[#icons + 1] = make_unicode(G[i])
        end
    end

    -- Build final layout (header/spacing were already in the original 'layout')
    local grid_w = 225
    do
        local sg2 = self._definitions and self._definitions.scenegraph_definition
        local node = sg2 and sg2.profile_preset_tooltip_grid
        if node and node.size then grid_w = node.size[1] or grid_w end
    end

    local spacing_proto = self._vp_spacing_proto or { widget_type = "dynamic_spacing", size = { 0, 10 } }
    spacing_proto.size[1] = grid_w
    self._vp_spacing_proto = spacing_proto

    local new_layout = { spacing_proto }
    t_append(new_layout, icons)
    new_layout[#new_layout + 1] = spacing_proto
    if delete_entry then new_layout[#new_layout + 1] = delete_entry end
    new_layout[#new_layout + 1] = spacing_proto

    local defs2                 = self._definitions
    local blueprints2           = defs2 and defs2.profile_preset_grid_blueprints
    local grid_obj              = self._profile_preset_tooltip_grid
    if grid_obj and blueprints2 then
        grid_obj:present_grid_layout(
            new_layout,
            blueprints2,
            callback(self, "cb_on_profile_preset_icon_grid_left_pressed"),
            nil, nil, nil,
            callback(self, "cb_on_profile_preset_icon_grid_layout_changed"),
            nil
        )

        -- clear sticky selection/glow
        local widgets = grid_obj:widgets()
        if widgets then
            for i = 1, #widgets do
                local c = widgets[i].content
                if c then
                    c.equipped = false
                    c.force_glow = false
                    if c.hotspot then
                        c.hotspot.is_selected = false
                        c.hotspot.is_focused = false
                    end
                end
            end
        end

        -- nudge the grid's scrollbar +5px to the right
        _nudge_grid_scrollbar(grid_obj, 5)
    end
end)

-- After vanilla sizes the grid/tooltip: widen slightly and clear selection/glow
mod:hook_safe(CLASS.ViewElementProfilePresets, "cb_on_profile_preset_icon_grid_layout_changed", function(self)
    local node = self._ui_scenegraph and self._ui_scenegraph.profile_preset_tooltip
    if node and node.size then
        local w = node.size[1] or 265
        local h = node.size[2] or 460
        self:_set_scenegraph_size("profile_preset_tooltip", w + 10, h + 0)
        self:_force_update_scenegraph()
    end

    local grid = self._profile_preset_tooltip_grid
    local widgets = grid and grid:widgets()
    if widgets then
        for i = 1, #widgets do
            local c = widgets[i].content
            if c then
                c.equipped = false
                c.force_glow = false
                if c.hotspot then
                    c.hotspot.is_selected = false
                    c.hotspot.is_focused  = false
                end
            end
        end
    end

    if grid then
        _nudge_grid_scrollbar(grid, 5)
    end
end)

mod:hook(CLASS.ViewElementProfilePresets, "cb_on_profile_preset_icon_grid_left_pressed",
    function(func, self, widget, element)
        if element and element.delete_button then
            if func then return func(self, widget, element) end
            if self._remove_profile_preset then return self:_remove_profile_preset(widget, element) end
            return
        end

        local icon_key = element and element.icon_key
        if not icon_key then
            if func then return func(self, widget, element) end
            return
        end

        local index = self._active_customize_preset_index
        if not index then return end
        local profile_preset_id = self:_get_profile_preset_id_by_widget_index(index)
        local profile_preset = ProfileUtils.get_profile_preset(profile_preset_id)
        if not profile_preset then return end

        -- Clear selection/highlight from the grid
        local grid = self._profile_preset_tooltip_grid
        local widgets = grid and grid:widgets()
        if widgets then
            for i = 1, #widgets do
                local c = widgets[i].content
                if c then
                    c.equipped = false
                    c.force_glow = false
                    if c.hotspot then
                        c.hotspot.is_selected = false
                        c.hotspot.is_focused  = false
                    end
                end
            end
        end

        local buttons = self._profile_buttons_widgets
        local btn = buttons and buttons[index]

        if s_sub(icon_key, 1, 8) == "unicode:" then
            -- Unicode path
            local hex = s_sub(icon_key, 9)
            local cp  = tonumber(hex, 16)
            local ch  = (element and element.text and element.text ~= "") and element.text or utf8(cp)
            if btn then
                btn.content.unicode = ch
                btn.content.icon    = nil
                if btn.style and btn.style.icon and btn.style.icon.color then
                    btn.style.icon.color[1] = 0
                end
            end
            profile_preset.custom_icon_key = icon_key
            Managers.save:queue_save()
            return
        end

        -- Non-unicode: prefer PRIVATE lookup ...
        local default_icon = PRIVATE_ICON_LOOKUP[icon_key]

        if default_icon and btn then
            local content   = btn.content
            content.icon    = default_icon
            content.unicode = nil
            if btn.style and btn.style.icon and btn.style.icon.color then
                btn.style.icon.color[1] = 255
            end
            profile_preset.custom_icon_key = icon_key
            Managers.save:queue_save()
            return
        end

        -- ...fallback to treating icon_key as a direct material path.
        if type(icon_key) == "string" and btn then
            local content   = btn.content
            content.icon    = icon_key
            content.unicode = nil
            if btn.style and btn.style.icon and btn.style.icon.color then
                btn.style.icon.color[1] = 255
            end
            profile_preset.custom_icon_key = icon_key
            Managers.save:queue_save()
            return
        end

        -- If none of the above, pass through to vanilla.
        if func then return func(self, widget, element) end
    end)

function mod.on_all_mods_loaded()
    -- Enforce current limit & ≥8 characters
    _apply_limit_to_settings()
    if MainMenuViewSettings then
        MainMenuViewSettings.max_num_characters = math.max(MainMenuViewSettings.max_num_characters or 0, 8)
    end
    -- No global icon registration here anymore (private pool only).
end

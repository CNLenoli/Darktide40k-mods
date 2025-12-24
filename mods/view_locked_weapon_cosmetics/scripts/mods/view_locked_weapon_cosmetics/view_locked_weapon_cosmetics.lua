--[[
    Name: View Locked Weapon Cosmetics
    Author: Alfthebigheaded
]]
local mod = get_mod("view_locked_weapon_cosmetics")
local ItemUtils = require("scripts/utilities/items")
local MasterItems = require("scripts/backend/master_items")
local UIWidget = require("scripts/managers/ui/ui_widget")
local ItemPassTemplates = require("scripts/ui/pass_templates/item_pass_templates")
local UISoundEvents = require("scripts/settings/ui/ui_sound_events")
local UISettings = require("scripts/settings/ui/ui_settings")
local ButtonPassTemplates = require("scripts/ui/pass_templates/button_pass_templates")
local UIFontSettings = require("scripts/managers/ui/ui_font_settings")
local ColorUtilities = require("scripts/utilities/ui/colors")

local weapon_cosmetic_items = {}
local alreadyRan = false
local display_equip_button = true
local lockedItems = {}
local base_item
------------------------------------------------------------------------------------------------------
--- Hooks into the inventory weapons cosmetics view, on selecting any item.
------------------------------------------------------------------------------------------------------
mod:hook_safe(
    CLASS.InventoryWeaponCosmeticsView, "_preview_element", function(self, element)
        local parent_item = self._presentation_item -- Just the weapon here
        local selected_item = self._previewed_item

        if self._selected_tab_index == 1 then
            if string.find(self._previewed_item.name, "trinket") then
                self._previewed_item = base_item
            else
                base_item = self._previewed_item
            end
            parent_item = self._previewed_item
        end

        -- hide equip button on locked items
        if self._selected_tab_index ~= 3 then
            mod.can_item_be_equipped(self, selected_item)
            local widgets_by_name = self._widgets_by_name
            widgets_by_name.equip_button.content.visible = display_equip_button

            -- Populate list of locked items
            if not alreadyRan then
                mod.list_locked_weapon_cosmetics(self, selected_item)
            end
        end
    end
)

mod:hook_safe(CLASS.InventoryWeaponCosmeticsView, "cb_switch_tab", function(self, index)
    alreadyRan = false
end)

local default_gear_item
mod:hook_safe(
    CLASS.InventoryWeaponCosmeticsView, "on_enter", function(self)
        default_gear_item = ItemPassTemplates.gear_item

        local weapon_item_size = UISettings.weapon_item_size
        local weapon_icon_size = UISettings.weapon_icon_size
        local icon_size = UISettings.icon_size
        local gadget_size = UISettings.gadget_size
        local gadget_item_size = UISettings.gadget_item_size
        local gadget_icon_size = UISettings.gadget_icon_size
        local item_icon_size = UISettings.item_icon_size

        local symbol_text_style = table.clone(UIFontSettings.header_3)

        symbol_text_style.text_color = Color.terminal_text_body_sub_header(255, true)
        symbol_text_style.default_color = Color.terminal_text_body_sub_header(255, true)
        symbol_text_style.hover_color = Color.terminal_icon_selected(255, true)
        symbol_text_style.selected_color = Color.terminal_corner_selected(255, true)
        symbol_text_style.font_size = 24
        symbol_text_style.drop_shadow = false

        local item_lock_symbol_text_style = table.clone(symbol_text_style)

        item_lock_symbol_text_style.text_horizontal_alignment = "right"
        item_lock_symbol_text_style.text_vertical_alignment = "bottom"
        item_lock_symbol_text_style.offset = {
            -10,
            -5,
            7,
        }

        local function item_change_function(content, style)
            local hotspot = content.hotspot
            local is_selected = hotspot.is_selected
            local is_focused = hotspot.is_focused
            local is_hover = hotspot.is_hover
            local default_color = style.default_color
            local selected_color = style.selected_color
            local hover_color = style.hover_color
            local color

            if is_selected or is_focused then
                color = selected_color
            elseif is_hover then
                color = hover_color
            else
                color = default_color
            end

            local progress = math.max(math.max(hotspot.anim_hover_progress or 0, hotspot.anim_select_progress or 0),
                hotspot.anim_focus_progress or 0)

            ColorUtilities.color_lerp(style.color, color, progress, style.color)
        end
        ItemPassTemplates.gear_item = {
            {
                content_id = "hotspot",
                pass_type = "hotspot",
                style = {
                    on_hover_sound = UISoundEvents.default_mouse_hover,
                    on_pressed_sound = UISoundEvents.default_click,
                },
            },
            {
                pass_type = "texture",
                style_id = "outer_shadow",
                value = "content/ui/materials/frames/dropshadow_medium",
                style = {
                    horizontal_alignment = "center",
                    scale_to_material = true,
                    vertical_alignment = "center",
                    color = Color.black(200, true),
                    size_addition = {
                        20,
                        20,
                    },
                },
            },
            {
                pass_type = "texture",
                style_id = "background",
                value = "content/ui/materials/backgrounds/default_square",
                style = {
                    color = Color.terminal_background_dark(nil, true),
                    selected_color = Color.terminal_background_selected(nil, true),
                },
            },
            {
                pass_type = "texture",
                style_id = "background_gradient",
                value = "content/ui/materials/gradients/gradient_vertical",
                style = {
                    horizontal_alignment = "center",
                    vertical_alignment = "center",
                    default_color = {
                        100,
                        33,
                        35,
                        37,
                    },
                    color = {
                        100,
                        33,
                        35,
                        37,
                    },
                    offset = {
                        0,
                        0,
                        1,
                    },
                },
            },
            {
                pass_type = "texture",
                style_id = "frame",
                value = "content/ui/materials/frames/frame_tile_2px",
                style = {
                    horizontal_alignment = "center",
                    vertical_alignment = "center",
                    color = Color.terminal_frame(nil, true),
                    default_color = Color.terminal_frame(nil, true),
                    selected_color = Color.terminal_frame_selected(nil, true),
                    hover_color = Color.terminal_frame_hover(nil, true),
                    offset = {
                        0,
                        0,
                        12,
                    },
                },
                change_function = item_change_function,
            },
            {
                pass_type = "texture",
                style_id = "corner",
                value = "content/ui/materials/frames/frame_corner_2px",
                style = {
                    horizontal_alignment = "center",
                    vertical_alignment = "center",
                    color = Color.terminal_corner(nil, true),
                    default_color = Color.terminal_corner(nil, true),
                    selected_color = Color.terminal_corner_selected(nil, true),
                    hover_color = Color.terminal_corner_hover(nil, true),
                    offset = {
                        0,
                        0,
                        13,
                    },
                },
                change_function = item_change_function,
            },
            {
                pass_type = "texture",
                style_id = "button_gradient",
                value = "content/ui/materials/gradients/gradient_diagonal_down_right",
                style = {
                    horizontal_alignment = "center",
                    vertical_alignment = "center",
                    default_color = Color.terminal_background_gradient(nil, true),
                    selected_color = Color.terminal_frame_selected(nil, true),
                    offset = {
                        0,
                        0,
                        1,
                    },
                },
                change_function = function(content, style)
                    ButtonPassTemplates.terminal_button_change_function(content, style)
                    ButtonPassTemplates.terminal_button_hover_change_function(content, style)
                end,
            },
            {
                pass_type = "texture",
                style_id = "inner_highlight",
                value = "content/ui/materials/frames/inner_shadow_medium",
                style = {
                    scale_to_material = true,
                    color = Color.terminal_frame(255, true),
                    offset = {
                        0,
                        0,
                        3,
                    },
                },
                change_function = function(content, style)
                    local hotspot = content.hotspot

                    style.color[1] = math.max(hotspot.anim_focus_progress, hotspot.anim_select_progress) * 255
                end,
            },
            {
                pass_type = "texture_uv",
                style_id = "icon",
                value = "content/ui/materials/icons/items/containers/item_container_landscape",
                value_id = "icon",
                style = {
                    horizontal_alignment = "center",
                    vertical_alignment = "top",
                    material_values = {},
                    offset = {
                        0,
                        0,
                        4,
                    },
                    uvs = {
                        {
                            (weapon_icon_size[1] - item_icon_size[1]) * 0.5 / weapon_icon_size[1],
                            (weapon_icon_size[2] - item_icon_size[2]) * 0.5 / weapon_icon_size[2],
                        },
                        {
                            1 - (weapon_icon_size[1] - item_icon_size[1]) * 0.5 / weapon_icon_size[1],
                            1 - (weapon_icon_size[2] - item_icon_size[2]) * 0.5 / weapon_icon_size[2],
                        },
                    },
                },
                visibility_function = function(content, style)
                    local use_placeholder_texture = content.use_placeholder_texture

                    if use_placeholder_texture and use_placeholder_texture == 0 then
                        return true
                    end

                    return false
                end,
            },
            {
                pass_type = "text",
                style_id = "owned",
                value = "",
                value_id = "owned",
                style = ItemPassTemplates.item_owned_text_style,
                visibility_function = function(content, style)
                    return content.owned
                end,
            },
            {
                pass_type = "text",
                style_id = "owned_count_text",
                value = "",
                value_id = "owned_count_text",
                style = ItemPassTemplates.gear_item_owned_count_style,
                visibility_function = function(content, style)
                    return content.owned_count_text
                end,
            },
            {
                pass_type = "rotated_texture",
                style_id = "loading",
                value = "content/ui/materials/loading/loading_small",
                style = {
                    angle = 0,
                    horizontal_alignment = "center",
                    vertical_alignment = "center",
                    size = {
                        80,
                        80,
                    },
                    color = {
                        60,
                        160,
                        160,
                        160,
                    },
                    offset = {
                        0,
                        0,
                        2,
                    },
                },
                visibility_function = function(content, style)
                    local use_placeholder_texture = content.use_placeholder_texture

                    if not use_placeholder_texture or use_placeholder_texture == 1 then
                        return true
                    end

                    return false
                end,
                change_function = function(content, style, _, dt)
                    local add = -0.5 * dt

                    style.rotation_progress = ((style.rotation_progress or 0) + add) % 1
                    style.angle = style.rotation_progress * math.pi * 2
                end,
            },
            {
                pass_type = "texture",
                style_id = "equipped_icon",
                value = "content/ui/materials/icons/items/equipped_label",
                style = {
                    horizontal_alignment = "right",
                    vertical_alignment = "top",
                    size = {
                        32,
                        32,
                    },
                    offset = {
                        0,
                        0,
                        16,
                    },
                },
                visibility_function = function(content, style)
                    return content.equipped
                end,
            },
            {
                pass_type = "rect",
                style = {
                    vertical_alignment = "bottom",
                    offset = {
                        0,
                        0,
                        3,
                    },
                    color = {
                        150,
                        0,
                        0,
                        0,
                    },
                    size = {
                        nil,
                        30,
                    },
                },
                visibility_function = function(content, style)
                    local is_locked = content.locked
                    local is_sold = content.has_price_tag and not content.sold

                    return is_locked or is_sold
                end,
            },
            {
                pass_type = "text",
                style_id = "price_text",
                value = "n/a",
                value_id = "price_text",
                style = ItemPassTemplates.gear_item_price_style,
                visibility_function = function(content, style)
                    return content.has_price_tag and not content.sold
                end,
            },
            {
                pass_type = "texture",
                style_id = "wallet_icon",
                value = "content/ui/materials/base/ui_default_base",
                value_id = "wallet_icon",
                style = {
                    horizontal_alignment = "right",
                    vertical_alignment = "bottom",
                    size = {
                        28,
                        20,
                    },
                    offset = {
                        -2,
                        -5,
                        12,
                    },
                    color = {
                        255,
                        255,
                        255,
                        255,
                    },
                },
                visibility_function = function(content, style)
                    return content.has_price_tag and not content.sold
                end,
            },
            {
                pass_type = "text",
                value = "",
                style = item_lock_symbol_text_style,
                visibility_function = function(content, style)
                    return content.locked
                end,
                change_function = ItemPassTemplates._symbol_text_change_function,
            },
            {
                pass_type = "text",
                value = "",
                value_id = "properties",
                style = ItemPassTemplates.item_properties_symbol_text_style,
                change_function = ItemPassTemplates._symbol_text_change_function,
            },
            {
                pass_type = "texture",
                value = "content/ui/materials/symbols/new_item_indicator",
                style = {
                    horizontal_alignment = "right",
                    vertical_alignment = "top",
                    size = {
                        100,
                        100,
                    },
                    offset = {
                        30,
                        -30,
                        5,
                    },
                    color = Color.terminal_corner_selected(255, true),
                },
                visibility_function = function(content, style)
                    return content.element.new_item_marker
                end,
                change_function = function(content, style)
                    local speed = 5
                    local anim_progress = 1 - (0.5 + math.sin(Application.time_since_launch() * speed) * 0.5)
                    local hotspot = content.hotspot

                    style.color[1] = 150 + anim_progress * 80

                    local hotspot = content.hotspot

                    if hotspot.is_selected or hotspot.on_hover_exit then
                        content.element.new_item_marker = nil

                        local element = content.element
                        local item = element and (element.real_item or element.item)

                        if content.element.remove_new_marker_callback and item then
                            content.element.remove_new_marker_callback(item)
                        end
                    end
                end,
            },
        }
    end)

mod:hook_safe(
    CLASS.InventoryWeaponCosmeticsView, "on_exit", function(self)
        ItemPassTemplates.gear_item = default_gear_item
    end
)

mod.can_item_be_equipped = function(self, selected_item)
    local found = false

    if selected_item.slot_weapon_skin and selected_item.slot_weapon_skin.__locked then
        found = true
    end
    for i = 1, #lockedItems do
        if lockedItems[i].name == selected_item.name or lockedItems[i].__gear_id == selected_item.gear_id then
            found = true
        end
    end

    if found then
        local widgets_by_name = self._widgets_by_name
        if widgets_by_name.display_name then
            widgets_by_name.display_name.content.text = " " .. widgets_by_name.display_name.content.text
        end
    end

    display_equip_button = not found
end

mod.generate_visual_item_function_skin = function(real_item, selected_item)
    local visual_item

    if real_item.gear then
        visual_item = MasterItems.create_preview_item_instance(selected_item)
    else
        visual_item = table.clone_instance(selected_item)
    end

    visual_item.gear_id = real_item.gear_id
    visual_item.slot_weapon_skin = real_item

    if visual_item.gear.masterDataInstance.overrides then
        visual_item.gear.masterDataInstance.overrides.slot_weapon_skin = real_item
    end

    return visual_item
end

mod.generate_visual_item_function_trinket = function(real_item, selected_item)
    return ItemUtils.weapon_trinket_preview_item(real_item)
end

local find_link_attachment_item_slot_path

function find_link_attachment_item_slot_path(target_table, slot_id, item, link_item, optional_path)
    local unused_trinket_name = "content/items/weapons/player/trinkets/unused_trinket"
    local path = optional_path or nil

    if target_table then
        for k, t in pairs(target_table) do
            if type(t) == "table" then
                if k == slot_id then
                    if not t.item or t.item ~= unused_trinket_name then
                        path = path and path .. "." .. k or k

                        if link_item then
                            t.item = item
                        end

                        return path, t.item
                    else
                        return nil
                    end
                else
                    local previous_path = path

                    path = path and path .. "." .. k or k

                    local alternative_path, path_item = find_link_attachment_item_slot_path(t, slot_id, item, link_item,
                        path)

                    if alternative_path then
                        return alternative_path, path_item
                    else
                        path = previous_path
                    end
                end
            end
        end
    end
end

mod.get_empty_item_function_trinket = function(selected_item)
    local visual_item

    if selected_item.gear then
        visual_item = MasterItems.create_preview_item_instance(selected_item)
    else
        visual_item = table.clone_instance(selected_item)
    end

    visual_item.empty_item = true
    visual_item.display_name = "__" .. visual_item.display_name

    local trinket_slot_order = {
        "slot_trinket_1",
        "slot_trinket_2",
    }

    for i = 1, #trinket_slot_order do
        local slot_id = trinket_slot_order[i]
        local link_item_to_slot = true

        if visual_item.__gear then
            if visual_item.__gear.masterDataInstance.overrides then
                find_link_attachment_item_slot_path(visual_item.__gear.masterDataInstance.overrides, slot_id, nil,
                    link_item_to_slot)
            end
        end

        if find_link_attachment_item_slot_path(visual_item.__master_item, slot_id, nil, link_item_to_slot) then
            break
        end
    end

    return visual_item
end

mod.get_empty_item_function_skin = function(selected_item)
    local visual_item

    if selected_item.gear then
        visual_item = MasterItems.create_preview_item_instance(selected_item)
    else
        visual_item = table.clone_instance(selected_item)
    end

    visual_item.empty_item = true
    visual_item.slot_weapon_skin = nil

    if visual_item.gear and visual_item.gear.masterDataInstance.overrides then
        visual_item.gear.masterDataInstance.overrides.slot_weapon_skin = nil
    end

    return visual_item
end

local FALLBACK_ITEMS_BY_SLOT = {
    slot_animation_emote_1 = "content/items/animations/emotes/emote_human_greeting_001_wave_01",
    slot_animation_emote_2 = "content/items/animations/emotes/emote_human_greeting_001_wave_01",
    slot_animation_emote_3 = "content/items/animations/emotes/emote_human_greeting_001_wave_01",
    slot_animation_emote_4 = "content/items/animations/emotes/emote_human_greeting_001_wave_01",
    slot_animation_emote_5 = "content/items/animations/emotes/emote_human_greeting_001_wave_01",
    slot_animation_end_of_round = "content/items/animations/emotes/emote_human_greeting_001_wave_01",
    slot_body_arms = "content/items/characters/player/human/attachments_default/slot_body_arms",
    slot_body_eye_color = "content/items/characters/player/eye_colors/eye_color_blue_01",
    slot_body_face = "content/items/characters/player/human/attachments_default/slot_body_face",
    slot_body_face_hair = "content/items/characters/player/human/attachments_default/slot_body_face",
    slot_body_face_implant = "content/items/characters/player/human/attachments_default/slot_body_face",
    slot_body_face_scar = "content/items/characters/player/human/attachments_default/slot_body_face",
    slot_body_face_tattoo = "content/items/characters/player/human/attachments_default/slot_body_face",
    slot_body_hair = "content/items/characters/player/human/attachments_default/slot_body_hair",
    slot_body_hair_color = "content/items/characters/player/hair_colors/hair_color_brown_01",
    slot_body_legs = "content/items/characters/player/human/attachments_default/slot_body_legs",
    slot_body_skin_color = "content/items/characters/player/skin_colors/skin_color_pale_01",
    slot_body_tattoo = "content/items/characters/player/human/attachments_default/slot_body_torso",
    slot_body_torso = "content/items/characters/player/human/attachments_default/slot_body_torso",
    slot_character_title = "content/items/titles/title_default",
    slot_device = "content/items/devices/empty_device",
    slot_gear_extra_cosmetic = "content/items/characters/player/human/attachments_default/slot_attachment",
    slot_gear_head = "content/items/characters/player/human/attachments_default/slot_gear_head",
    slot_gear_lowerbody = "content/items/characters/player/human/attachments_default/slot_gear_legs",
    slot_gear_upperbody = "content/items/characters/player/human/attachments_default/slot_gear_torso",
    slot_insignia = "content/items/2d/insignias/insignia_default",
    slot_pocketable = "content/items/pocketable/empty_pocketable",
    slot_pocketable_small = "content/items/pocketable/empty_pocketable",
    slot_portrait_frame = "content/items/2d/portrait_frames/portrait_frame_default",
    slot_primary = "content/items/weapons/player/melee/unarmed",
    slot_secondary = "content/items/weapons/player/melee/unarmed",
    slot_skin_set = "content/items/characters/player/sets/empty_set",
    slot_trinket_1 = "content/items/weapons/player/trinkets/empty_trinket",
    slot_unarmed = "content/items/weapons/player/melee/unarmed",
    slot_weapon_skin = "content/items/weapons/player/skins/lasgun/lasgun_p1_m001",
}

if BUILD == "release" then
    FALLBACK_ITEMS_BY_SLOT.slot_body_face_tattoo = "content/items/characters/player/human/face_tattoo/empty_face_tattoo"
    FALLBACK_ITEMS_BY_SLOT.slot_body_face_scar = "content/items/characters/player/human/face_scars/empty_face_scar"
    FALLBACK_ITEMS_BY_SLOT.slot_body_face_hair = "content/items/characters/player/human/face_hair/empty_face_hair"
    FALLBACK_ITEMS_BY_SLOT.slot_body_hair = "content/items/characters/player/human/hair/empty_hair"
    FALLBACK_ITEMS_BY_SLOT.slot_body_tattoo = "content/items/characters/player/human/body_tattoo/empty_body_tattoo"
    FALLBACK_ITEMS_BY_SLOT.slot_body_eye_color = "content/items/characters/player/eye_colors/eye_color_blue_01"
    FALLBACK_ITEMS_BY_SLOT.slot_body_hair_color = "content/items/characters/player/hair_colors/hair_color_brown_01"
    FALLBACK_ITEMS_BY_SLOT.slot_gear_extra_cosmetic = "items/characters/player/human/backpacks/empty_backpack"
    FALLBACK_ITEMS_BY_SLOT.slot_gear_head = "content/items/characters/player/human/gear_head/empty_headgear"
    FALLBACK_ITEMS_BY_SLOT.slot_gear_lowerbody = "content/items/characters/player/human/gear_lowerbody/empty_lowerbody"
    FALLBACK_ITEMS_BY_SLOT.slot_gear_upperbody = "content/items/characters/player/human/gear_upperbody/empty_upperbody"
end

local function _fallback_item(gear)
    local instance_id = gear.masterDataInstance.id

    Log.error("MasterItemCache", string.format("No master data for item with id %s", instance_id))

    local slot = gear.slots and gear.slots[1]
    local fallback_name = slot and FALLBACK_ITEMS_BY_SLOT[slot]

    if not fallback_name then
        Log.error("MasterItemCache", string.format("No fallback item found for %s in slot %s", instance_id, slot))

        return nil
    end

    Log.warning("MasterItemCache", string.format("Using fallback with name %s", fallback_name))

    local fallback = rawget(MasterItems.get_cached(), fallback_name)

    return fallback
end

local _merge_item_data_recursive

function _merge_item_data_recursive(dest, source)
    for key, value in pairs(source) do
        local is_table = type(value) == "table"

        if value == source then
            dest[key] = dest
        elseif is_table and type(dest[key]) == "table" then
            _merge_item_data_recursive(dest[key], value)
        else
            dest[key] = value
        end
    end

    return dest
end

local function _validate_overrides(overrides)
    local traits = overrides.traits

    if traits then
        for i = #traits, 1, -1 do
            local data = traits[i]
            local trait_id = data.id
            local trait_exists = rawget(MasterItems.get_cached(), trait_id)

            if not trait_exists then
                table.remove(traits, i)
            end
        end
    end

    local perks = overrides.perks

    if perks then
        for i = #perks, 1, -1 do
            local data = perks[i]
            local perk_id = data.id
            local perk_exists = rawget(MasterItems.get_cached(), perk_id)

            if not perk_exists then
                table.remove(perks, i)
            end
        end
    end
end

local function _update_master_data(item_instance)
    rawset(item_instance, "__master_ver", MasterItems.get_cached_version())

    local gear = rawget(item_instance, "__gear")
    local item = rawget(MasterItems.get_cached(), gear.masterDataInstance.id)

    item = item or _fallback_item(gear)

    if item then
        local clone = table.clone(item)
        local overrides = gear.masterDataInstance.overrides

        if overrides then
            _validate_overrides(overrides)
            _merge_item_data_recursive(clone, overrides)
        end

        local count = gear.count

        if count then
            clone.count = count
        end

        local temp_overrides = rawget(item_instance, "__temp_overrides")

        if temp_overrides then
            _merge_item_data_recursive(clone, temp_overrides)
        end

        rawset(item_instance, "__master_item", clone)
        rawset(item_instance, "set_temporary_overrides", function(self, new_temp_overrides)
            rawset(item_instance, "__temp_overrides", new_temp_overrides)

            return _update_master_data(item_instance)
        end)

        return true
    end

    return false
end

local function _item_plus_overrides(item, gear, gear_id, is_preview_item)
    local gearid = math.uuid() or gear_id

    local masterDataInstance = {
        id = item.name
    }

    local slots = {
        item.slots
    }

    local __gear = {
        uuid = gearid,
        masterDataInstance = masterDataInstance,
        slots = slots
    }

    local item_instance = {
        __master_item = item,
        __gear = __gear,
        __gear_id = gearid,
        __original_gear_id = is_preview_item and gear_id,
        __is_preview_item = is_preview_item and true or false,
        __locked = true
    }

    setmetatable(item_instance, {
        __index = function(t, field_name)
            local master_ver = rawget(item_instance, "__master_ver")

            if master_ver ~= MasterItems.get_cached_version() then
                local success = _update_master_data(item_instance)

                if not success then
                    Log.error("MasterItems", "[_item_plus_overrides][1] could not update master data with %s",
                        gear.masterDataInstance.id)

                    return nil
                end
            end

            if field_name == "gear_id" then
                return rawget(item_instance, "__gear_id")
            end

            if field_name == "gear" then
                return rawget(item_instance, "__gear")
            end

            local master_item = rawget(item_instance, "__master_item")

            if not master_item then
                Log.warning("MasterItemCache",
                    string.format("No master data for item with id %s", gear.masterDataInstance.id))

                return nil
            end

            local field_value = master_item[field_name]

            if field_name == "rarity" and field_value == -1 then
                return nil
            end

            return field_value
        end,
        __newindex = function(t, field_name, value)
            if is_preview_item then
                rawset(t, field_name, value)
            else
                ferror("Not allowed to modify inventory items - %s[%s]", rawget(item_instance, "__gear_id"), field_name)
            end
        end,
        __tostring = function(t)
            local master_item = rawget(item_instance, "__master_item")

            return string.format("master_item: [%s] gear_id: [%s]", tostring(master_item and master_item.name),
                tostring(rawget(item_instance, "__gear_id")))
        end,
    })


    local success = _update_master_data(item_instance)

    if not success then
        Log.error("MasterItems", "[_item_plus_overrides][2] could not update master data with %s",
            gear.masterDataInstance.id)

        return nil
    end

    return item_instance
end

mod.list_locked_weapon_cosmetics = function(self, selected_item)
    local weapon_cosmetics = {}
    weapon_cosmetics = mod.get_weapon_cosmetic_items(self)
    -- set skin or trinket
    local selected_item_slot = "slot_weapon_skin"
    if self._selected_tab_index == 1 then
        selected_item_slot = "slot_weapon_skin"
    else
        selected_item_slot = "slot_trinket_1"
    end

    local current_weapon_cosmetics = weapon_cosmetics[selected_item_slot]

    local selected_item_weapon_template = selected_item.weapon_template

    local layout = {}

    local content = self._tabs_content[self._selected_tab_index]
    local get_empty_item = content.get_empty_item
    local filter_on_weapon_template = content.filter_on_weapon_template

    if get_empty_item and selected_item_slot == "slot_weapon_skin" then
        local empty_item = mod.get_empty_item_function_skin(selected_item)

        layout[#layout + 1] = {
            widget_type = "item_icon",
            sort_data = {
                display_name = "loc_weapon_cosmetic_empty",
            },
            item = empty_item,
            slot_name = selected_item_slot
        }
    elseif get_empty_item and selected_item_slot == "slot_trinket_1" then
        local empty_item = mod.get_empty_item_function_trinket(selected_item)

        layout[#layout + 1] = {
            widget_type = "item_icon",
            sort_data = {
                display_name = "loc_weapon_cosmetic_empty",
            },
            item = empty_item,
            slot_name = selected_item_slot
        }
    end

    local unlocked_trinkets = {}

    -- Add unlocked cosmetics
    for i = 1, #self._inventory_items do
        local item = self._inventory_items[i]
        local valid = true

        if item then
            if filter_on_weapon_template then
                local weapon_template_restriction = item.weapon_template_restriction

                valid = weapon_template_restriction and
                    table.contains(weapon_template_restriction, selected_item_weapon_template) and true or false
            end
            if valid then
                if selected_item.__master_item.name == item.name or selected_item.gear_id == item.gear_id then
                    display_equip_button = true
                end

                local visual_item
                if self._selected_tab_index == 1 then
                    visual_item = mod.generate_visual_item_function_skin(item, selected_item)
                else
                    visual_item = mod.generate_visual_item_function_trinket(item, selected_item)
                    unlocked_trinkets[#unlocked_trinkets + 1] = item
                end
                local gear_id = item.gear_id
                local is_new = self._context and self._context.new_items_gear_ids and
                    self._context.new_items_gear_ids[gear_id]
                local remove_new_marker_callback

                if is_new then
                    remove_new_marker_callback = self._parent and callback(self._parent, "remove_new_item_mark")
                end

                layout[#layout + 1] = {
                    widget_type = "item_icon",
                    sort_data = item,
                    item = visual_item,
                    real_item = item,
                    slot_name = selected_item_slot,
                    new_item_marker = is_new,
                    remove_new_marker_callback = remove_new_marker_callback
                }
            end
        end
    end

    if self._selected_tab_index ~= 3 then
        -- Add divider
        layout[#layout + 1] = {
            widget_type = "divider"
        }
    end

    if selected_item_slot == "slot_weapon_skin" and not string.find("trinket", selected_item.name) then
        for cosmetic_group_name, items in pairs(current_weapon_cosmetics) do
            -- Add locked cosmetics
            for i = 1, #items do
                local item = _item_plus_overrides(items[i])

                local valid = true

                if item then
                    if filter_on_weapon_template then
                        local weapon_template_restriction = item.weapon_template_restriction

                        valid = weapon_template_restriction and
                            table.contains(weapon_template_restriction, selected_item_weapon_template) and true or
                            false
                    end
                    if valid then
                        if selected_item.__master_item.name == item.name or selected_item.gear_id == item.gear_id then
                            display_equip_button = false
                        end

                        local visual_item
                        local continue = true
                        if self._selected_tab_index == 1 then
                            visual_item = mod.generate_visual_item_function_skin(item, selected_item)
                        else
                            visual_item = mod.generate_visual_item_function_trinket(item, selected_item)
                            for j = 1, #unlocked_trinkets do
                                if item.name == unlocked_trinkets[j].__master_item.name then
                                    continue = false
                                end
                            end
                        end
                        local gear_id = item.gear_id
                        local is_new = self._context and self._context.new_items_gear_ids and
                            self._context.new_items_gear_ids[gear_id]
                        local remove_new_marker_callback

                        if is_new then
                            remove_new_marker_callback = self._parent and
                                callback(self._parent, "remove_new_item_mark")
                        end

                        -- Filter out unknown sources AND COMMODORES VESTURE ITEMS (only show available items)
                        if item.source == nil or item.source < 1 then
                            continue = false
                        end

                        if continue then
                            lockedItems[#lockedItems + 1] = item
                            layout[#layout + 1] = {
                                widget_type = "gear_item", -- item_icon
                                sort_data = item,
                                item = visual_item,
                                real_item = item,
                                slot_name = selected_item_slot,
                                new_item_marker = is_new,
                                remove_new_marker_callback = remove_new_marker_callback,
                                locked = true,
                                slot = selected_item_slot
                            }
                        end
                    end
                end
            end
        end
    elseif selected_item_slot == "slot_trinket_1" then
        -- Add locked cosmetics
        for i = 1, #current_weapon_cosmetics do
            local item = _item_plus_overrides(current_weapon_cosmetics[i])

            local valid = true

            if item then
                if filter_on_weapon_template then
                    local weapon_template_restriction = item.weapon_template_restriction

                    valid = weapon_template_restriction and
                        table.contains(weapon_template_restriction, selected_item_weapon_template) and true or
                        false
                end
                if valid then
                    if selected_item.__master_item.name == item.name or selected_item.gear_id == item.gear_id then
                        display_equip_button = false
                    end

                    local visual_item
                    local continue = true
                    if self._selected_tab_index == 1 then
                        visual_item = mod.generate_visual_item_function_skin(item, selected_item)
                    else
                        visual_item = mod.generate_visual_item_function_trinket(item, selected_item)
                        for j = 1, #unlocked_trinkets do
                            if item.name == unlocked_trinkets[j].__master_item.name then
                                continue = false
                            end
                        end
                    end
                    local gear_id = item.gear_id
                    local is_new = self._context and self._context.new_items_gear_ids and
                        self._context.new_items_gear_ids[gear_id]
                    local remove_new_marker_callback

                    if is_new then
                        remove_new_marker_callback = self._parent and
                            callback(self._parent, "remove_new_item_mark")
                    end

                    -- Filter out unknown sources AND COMMODORES VESTURE ITEMS (only show available items)
                    if item.source == nil or item.source < 1 then
                        continue = false
                    end

                    if continue then
                        lockedItems[#lockedItems + 1] = item
                        layout[#layout + 1] = {
                            widget_type = "gear_item", -- item_icon
                            sort_data = item,
                            item = visual_item,
                            real_item = item,
                            slot_name = selected_item_slot,
                            new_item_marker = is_new,
                            remove_new_marker_callback = remove_new_marker_callback,
                            locked = true,
                            slot = selected_item_slot
                        }
                    end
                end
            end
        end
    end

    self._offer_items_layout = table.clone_instance(layout)
    self:_present_layout_by_slot_filter()
    alreadyRan = true
end

mod.get_weapon_cosmetic_items = function(self)
    MasterItems.refresh()

    local getTrinkets = true
    local getWeapons = true

    local total_items = 0
    if weapon_cosmetic_items["slot_weapon_skin"] and weapon_cosmetic_items["slot_trinket_1"] then
        total_items = total_items + #weapon_cosmetic_items["slot_weapon_skin"] + #weapon_cosmetic_items
            ["slot_trinket_1"]
        getTrinkets = false
        getWeapons = false
    end
    if weapon_cosmetic_items["slot_weapon_skin"] then
        total_items = total_items + #weapon_cosmetic_items["slot_weapon_skin"]
        getWeapons = false
    end
    if weapon_cosmetic_items["slot_trinket_1"] then
        total_items = total_items + #weapon_cosmetic_items["slot_trinket_1"]
        getTrinkets = false
    end

    if total_items == 0 then
        local item_definitions = MasterItems.get_cached()

        for item_name, item in pairs(item_definitions) do
            repeat
                local slots = item.slots
                local gearid = item.__gear_id
                if gearid then
                    gearid[#gearid + 1] = gearid
                end
                local slot = slots and slots[1]

                if slot == "slot_weapon_skin" or slot == "slot_trinket_1" then
                    -- filter out skins for wrong weapon types
                    if slot == "slot_weapon_skin" and getWeapons then
                        local is_item_stripped = true
                        local strip_tags_table = Application.get_strip_tags_table()

                        if table.size(item.feature_flags) == 0 then
                            is_item_stripped = false
                        else
                            for _, feature_flag in pairs(item.feature_flags) do
                                if strip_tags_table[feature_flag] == true then
                                    is_item_stripped = false

                                    break
                                end
                            end
                        end

                        if is_item_stripped then
                            break
                        end

                        if weapon_cosmetic_items[slot] == nil then
                            weapon_cosmetic_items[slot] = {}
                        end

                        if weapon_cosmetic_items[slot][item.preview_item] == nil then
                            weapon_cosmetic_items[slot][item.preview_item] = {}
                        end

                        -- Filter out unlocked items
                        local locked = true
                        for i = 1, #self._inventory_items do
                            if item.name == self._inventory_items[i].__master_item.name then
                                locked = false
                                break
                            end
                        end

                        if locked then
                            weapon_cosmetic_items[slot][item.preview_item][#weapon_cosmetic_items[slot][item.preview_item] + 1] =
                                item
                        end
                    end
                    if slot == "slot_trinket_1" and getTrinkets then
                        if weapon_cosmetic_items[slot] == nil then
                            weapon_cosmetic_items[slot] = {}
                        end

                        weapon_cosmetic_items[slot][#weapon_cosmetic_items[slot] + 1] = item
                    end
                end
            until true
        end
    end

    return weapon_cosmetic_items
end

mod.sort_comparator = function(definitions)
    return function(a, b)
        local a_item, b_item = a.item, b.item

        if a_item and b_item then
            if a_item.empty_item == true then
                return true
            elseif b_item.empty_item == true then
                return false
            end

            for i = 1, #definitions, 2 do
                local order, func = definitions[i], definitions[i + 1]
                local is_lt = func(a_item, b_item)

                if is_lt ~= nil then
                    if order == "<" or order == "true" then
                        return is_lt
                    else
                        return not is_lt
                    end
                end
            end
        end

        return nil
    end
end

mod:hook_require("scripts/ui/views/inventory_weapon_cosmetics_view/inventory_weapon_cosmetics_view", function(instance)
    instance._setup_sort_options = function(self)
        if not self._sort_options then
            self._sort_options = {
                {
                    display_name = Localize("loc_inventory_item_grid_sort_title_format_increasing_letters", true, {
                        sort_name = Localize("loc_inventory_item_grid_sort_title_name"),
                    }),
                    sort_function = function(a, b)
                        local a_locked, b_locked = a.locked, b.locked

                        if not a_locked and b_locked == true then
                            return true
                        elseif not b_locked and a_locked == true then
                            return false
                        end

                        if a.widget_type == "divider" and not b_locked or b.widget_type == "divider" and a_locked == true then
                            return false
                        elseif a.widget_type == "divider" and b_locked == true or b.widget_type == "divider" and not a_locked then
                            return true
                        end

                        return ItemUtils.sort_comparator({
                            "<",
                            ItemUtils.compare_item_name,
                        })(a, b)
                    end,
                },
                {
                    display_name = Localize("loc_inventory_item_grid_sort_title_format_decreasing_letters", true, {
                        sort_name = Localize("loc_inventory_item_grid_sort_title_name"),
                    }),
                    sort_function = function(a, b)
                        local a_locked, b_locked = a.locked, b.locked

                        if not a_locked and b_locked == true then
                            return true
                        elseif not b_locked and a_locked == true then
                            return false
                        end

                        if a.widget_type == "divider" and not b_locked or b.widget_type == "divider" and a_locked == true then
                            return false
                        elseif a.widget_type == "divider" and b_locked == true or b.widget_type == "divider" and not a_locked then
                            return true
                        end

                        return mod.sort_comparator({
                            ">",
                            ItemUtils.compare_item_name,
                        })(a, b)
                    end,
                },
            }
        end

        local sort_callback = callback(self, "cb_on_sort_button_pressed")

        self._item_grid:setup_sort_button(self._sort_options, sort_callback)
    end
end)

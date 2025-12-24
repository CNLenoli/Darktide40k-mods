--[[
    Name: View Premium Character Cosmetics
    Author: Alfthebigheaded
]]
local mod = get_mod("view_premium_character_cosmetics")
local MasterItems = require("scripts/backend/master_items")

mod:hook_safe(
    CLASS.InventoryCosmeticsView, "_start_show_layout", function(self, element)
        mod.list_premium_cosmetics(self)
    end
)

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

mod.list_premium_cosmetics = function(self)
    local selected_item_slot = self._selected_slot

    if selected_item_slot.name == "slot_gear_head" or selected_item_slot.name == "slot_gear_lowerbody" or selected_item_slot.name == "slot_gear_upperbody" or selected_item_slot.name == "slot_gear_extra_cosmetic" then
        local current_cosmetics = mod.get_cosmetic_items(self, selected_item_slot.name)

        local layout = {}

        local unlocked_items = {}
        -- Add unlocked cosmetics
        local player = self._preview_player
        local profile = player:profile()
        local currentarchetype = profile.archetype
        local currentbreed = currentarchetype.breed

        for i = 1, #self._inventory_items do
            local item = self._inventory_items[i]

            if item then
                local forcurrentbreed = false
                if item.breeds then
                    for x, breed in pairs(item.breeds) do
                        if breed == currentbreed then
                            if item.archetypes then
                                for y, archetypename in pairs(item.archetypes) do
                                    if archetypename == currentarchetype.name then
                                        forcurrentbreed = true
                                    end
                                end
                            else
                                forcurrentbreed = true
                            end
                        end
                    end
                    if forcurrentbreed then
                        local gear_id = item.gear_id
                        local is_new = self._context and self._context.new_items_gear_ids and
                            self._context.new_items_gear_ids[gear_id]
                        local remove_new_marker_callback

                        if is_new then
                            remove_new_marker_callback = self._parent and callback(self._parent, "remove_new_item_mark")
                        end

                        unlocked_items[#unlocked_items + 1] = item.__master_item.name
                        layout[#layout + 1] = {
                            widget_type = "gear_item",
                            sort_data = item,
                            item = item,
                            slot = selected_item_slot,
                            new_item_marker = is_new,
                            remove_new_marker_callback = remove_new_marker_callback,
                            profile = profile
                        }
                    end
                end
            end
        end

        -- Add divider
        layout[#layout + 1] = {
            widget_type = "divider"
        }

        -- Add locked cosmetics
        for i = 1, #current_cosmetics do
            local item = _item_plus_overrides(current_cosmetics[i], current_cosmetics[i].__gear,
                current_cosmetics[i].__gear_id, false)
            if item then
                local continue = true

                local gear_id = item.gear_id
                local is_new = self._context and self._context.new_items_gear_ids and
                    self._context.new_items_gear_ids[gear_id]
                local remove_new_marker_callback

                if is_new then
                    remove_new_marker_callback = self._parent and
                        callback(self._parent, "remove_new_item_mark")
                end

                -- filter out unlocked items
                for x, unlocked_item_name in pairs(unlocked_items) do
                    if item.name == unlocked_item_name then
                        continue = false
                    end
                end

                -- Filter out unknown sources
                if item.source == nil or item.source < 1 then
                    continue = false
                end

                if continue then
                    layout[#layout + 1] = {
                        widget_type = "gear_item", -- item_icon
                        sort_data = item,
                        item = item,
                        slot = selected_item_slot,
                        new_item_marker = is_new,
                        remove_new_marker_callback = remove_new_marker_callback,
                        locked = true,
                        profile = profile
                    }
                end
            end
        end

        self._offer_items_layout = table.clone_instance(layout)
        self:_present_layout_by_slot_filter(nil, nil, selected_item_slot.display_name)
    end
end

mod.get_cosmetic_items = function(self, selectedslot)
    local item_definitions = MasterItems.get_cached()
    local cosmetic_items = {}

    local player = self._preview_player
    local profile = player:profile()
    local currentarchetype = profile.archetype
    local currentbreed = currentarchetype.breed

    for item_name, item in pairs(item_definitions) do
        repeat
            local slots = item.slots
            local slot = slots and slots[1]
            if slot == "slot_gear_head" or slot == "slot_gear_lowerbody" or slot == "slot_gear_upperbody" or slot == "slot_gear_extra_cosmetic" then
                local gearid = item.__gear_id
                if gearid then
                    gearid[#gearid + 1] = gearid
                end

                local forcurrentbreed = false
                if slot and slot == selectedslot and item.breeds then
                    for x, breed in pairs(item.breeds) do
                        if breed == currentbreed then
                            if item.archetypes then
                                for y, archetypename in pairs(item.archetypes) do
                                    if archetypename == currentarchetype.name then
                                        forcurrentbreed = true
                                    end
                                end
                            else
                                forcurrentbreed = true
                            end
                        end
                    end
                    if forcurrentbreed then
                        cosmetic_items[#cosmetic_items + 1] = item
                    end
                end
            end
        until true
    end

    return cosmetic_items
end

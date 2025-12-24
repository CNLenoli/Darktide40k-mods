--[[
┌───────────────────────────────────────────────────────────────────────────────────────────┐
│ Mod Name: Nav Map		                                                                    │
│ Mod Description: Provides a simple customizable minimap and overlay map.		            │
│ Mod Author: Seph (Steam: Concoction of Constitution)                                      │
└───────────────────────────────────────────────────────────────────────────────────────────┘
--]]
local mod = get_mod("NavMap")

-- Big thanks to FunkTheMonk for providing code for retrieving NavMesh data - What a king!
-- funkthemonk — 04/29/2024 5:53 PM - making-mods
-- https://discord.com/channels/1048312349867646996/1079236027690012773/1234653833599385602



local world
local MapGui
local MinimapGui
local UnitGui
local BorderGui

local ScriptGui = require("scripts/foundation/utilities/script_gui")
local mapA = {}
local mapB = {}
local mapC = {}
local mapTriangles = {}
local mapLines = {}
local mapLinesPX = {}
local mapLinesPY = {}
local hMapLines = 0
local hMapLinesPX = {}
local hMapLinesPY = {}
local units = {}
local unitColors = {}
local unitSizes = {}
local unitSquares = {}
local activeMap = "None"





local s = 5.0
local offsetX = 1720.0
local offsetY = 723.0
local BoffsetX = 200.0
local BoffsetY = 200.0
local MMoffsetX = 200.0
local MMoffsetY = 200.0

local borderColor = {1,1,1,1}
local minimapColor = {1,0,0,0}
local mapColor = {1,1,1,1}
local unitColor = {1,0,1,0}

local borderSize = 500
local mDotSize = 1
local uDotSize = 1

local pL
local lineP = function (gui, p1)
    pL = Gui.rect(gui, p1, Vector2(0,0), Color.blue())
end

local lineCreate = function (t, gui, p, size, color)
    if t then table.insert(t, Gui.rect(gui, p, size or Vector2(1,1), color or Color.white()))
    else Gui.rect(gui, p or Vector2(0,0), size or Vector2(1,1), color or Color.white())
    end
end
local lineUpdate = function (gui, ID, p, size, color)
    Gui.update_rect(gui, ID, p, size, color)
end

local clearMap = function()
    if not (world and UnitGui) then return end
    if world and MapGui then World.destroy_gui(world, MapGui) end
    if world and MinimapGui then World.destroy_gui(world, MinimapGui) end
    if world and UnitGui then World.destroy_gui(world, UnitGui) end
    if world and BorderGui then World.destroy_gui(world, BorderGui) end
    MapGui = nil
    MinimapGui = nil
    UnitGui = nil
    BorderGui = nil
    world = nil

    mapLines = {} 
    mapLinesPX = {} 
    mapLinesPY = {} 

    hMapLines = 0 
    hMapLinesPX = {} 
    hMapLinesPY = {} 

    unitSquares = {}
    units = {}
    unitColors = {}
    unitSizes = {}
    activeMap = "None"
    mapTriangles = {}
    mapA = {}
    mapB = {}
    mapC = {}
end


local updateSettings = function()
    s = mod:get("defaultZoom")
    borderSize = mod:get("mmSize")
    MMoffsetX = borderSize/2.0
    MMoffsetY = borderSize/2.0
    BoffsetX = mod:get("MMX")
    BoffsetY = mod:get("MMY")
    mDotSize = mod:get("mDotSize")
    uDotSize = mod:get("uDotSize")
    borderColor = {mod:get("BA")*255,mod:get("BR")*255,mod:get("BG")*255,mod:get("BB")*255}
    minimapColor = {mod:get("BGA")*255,mod:get("BGR")*255,mod:get("BGG")*255,mod:get("BGB")*255}
    mapColor = {mod:get("mapA")*255,mod:get("mapR")*255,mod:get("mapG")*255,mod:get("mapB")*255}
    unitColor = {mod:get("unitA")*255,mod:get("unitR")*255,mod:get("unitG")*255,mod:get("unitB")*255}
    clearMap()
end

function mod.on_setting_changed(setting_id)
    updateSettings()
end
function mod.on_enabled(setting_id)
    updateSettings()
end


function mod.on_unload(exit_game)
    clearMap()
end











local genNav = function()
    mapTriangles = {}
    mapA = {}
    mapB = {}
    mapC = {}
    local nav_world = Managers.state.nav_mesh._nav_world
    GwNavWorld.build_database_visual_representation(nav_world)
    
    local tiles = GwNavWorld.database_tile_count(nav_world)

    for ti = 1, tiles do
        local triangles = GwNavWorld.database_tile_triangle_count(nav_world, ti)
        for tr = 1, triangles do
            local a, b, c = GwNavWorld.database_triangle(nav_world, ti, tr)
            if a and b and c then
                table.insert(mapA, Vector3Box(a[1], a[2], a[3]))
                table.insert(mapB, Vector3Box(b[1], b[2], b[3]))
                table.insert(mapC, Vector3Box(c[1], c[2], c[3]))
            end
        end
    end
end

local genMap = function()
    if not world then world = Managers.world:world("level_world") end
    if not MapGui and world then MapGui = World.create_screen_gui(world, 0, 0) end
    if mapA[1] then
        for i=1, #mapA do
            local v1 = mapA[i]:unbox()
            lineCreate(nil, MapGui, Vector3(-v1[1]*s, v1[2]*s, 0), Vector2(mDotSize, mDotSize), Color(mapColor[1], mapColor[2], mapColor[3], mapColor[4]))
        end
    end
end


local genMinimap = function()
    mapLines = {} 
    mapLinesPX = {} 
    mapLinesPY = {} 

    hMapLines = 0 
    hMapLinesPX = {} 
    hMapLinesPY = {} 
    if not world then world = Managers.world:world("level_world") end
    if not MinimapGui and world then MinimapGui = World.create_screen_gui(world, 0, 0) end
    local pos
    if Managers.player then p = Managers.player:local_player(1) end
    if p and p.player_unit then pos = Unit.local_position(p.player_unit, 1) end
    pos[1] = pos[1]*s + MMoffsetX
    pos[2] = -pos[2]*s + MMoffsetY
    if mapA[1] then
        for i=1, #mapA do
            local v1 = mapA[i]:unbox()
            local pX = -v1[1]*s
            local pY = v1[2]*s
            if pX + pos[1] > 0 and pX + pos[1] < borderSize and pY + pos[2] > 0 and pY + pos[2] < borderSize then
                lineCreate(mapLines, MinimapGui, Vector2(pX, pY, 0), Vector2(mDotSize, mDotSize), Color(mapColor[1], mapColor[2], mapColor[3], mapColor[4]))
                table.insert(mapLinesPX, pX)
                table.insert(mapLinesPY, pY)
            else
                hMapLines = hMapLines + 1
                table.insert(hMapLinesPX, pX)
                table.insert(hMapLinesPY, pY)
            end
        end
    end
end

local genMinimapBorder = function()
    if not world then world = Managers.world:world("level_world") end
    if not BorderGui and world then BorderGui = World.create_screen_gui(world, 0, 0) end
    lineCreate(nil, BorderGui, Vector3(BoffsetX, BoffsetY, -2), Vector2(borderSize, borderSize), Color(minimapColor[1], minimapColor[2], minimapColor[3], minimapColor[4]))
    lineCreate(nil, BorderGui, Vector3(BoffsetX, BoffsetY, -1), Vector2(borderSize, 1), Color(borderColor[1], borderColor[2], borderColor[3], borderColor[4]))
    lineCreate(nil, BorderGui, Vector3(BoffsetX, BoffsetY + borderSize, -1), Vector2(borderSize, 1), Color(borderColor[1], borderColor[2], borderColor[3], borderColor[4]))
    lineCreate(nil, BorderGui, Vector3(BoffsetX, BoffsetY, -1), Vector2(1, borderSize), Color(borderColor[1], borderColor[2], borderColor[3], borderColor[4]))
    lineCreate(nil, BorderGui, Vector3(BoffsetX + borderSize, BoffsetY, -1), Vector2(1, borderSize), Color(borderColor[1], borderColor[2], borderColor[3], borderColor[4]))
    -- lineCreate(nil, BorderGui, Vector2(BoffsetX + borderSize/2, BoffsetY + borderSize/2, 1), Vector2(10, 10), Color.blue())
end




local genUnits = function()
    if not world then world = Managers.world:world("level_world") end
    if not UnitGui and world then UnitGui = World.create_screen_gui(world, 0, 0) end
    if not UnitGui then return end
    local netUnits = Managers.state.unit_spawner._network_units
    unitSquares = {}
    unitColors = {}
    unitSizes = {}
    units = {}
    for n, u in pairs(netUnits) do
        table.insert(units, u)
    end
    for i, u in ipairs(units) do
        lineCreate(unitSquares, UnitGui, Vector2(0, 0))
        table.insert(unitColors, unitColor)
        table.insert(unitSizes, 1)
    end
end


local genPlayer = function()
    local p
    local pos
    if Managers.player then p = Managers.player:local_player(1) end
    if p and p.player_unit then pos = Unit.local_position(p.player_unit, 1) end

    if world and UnitGui then
        -- lineP(gui, Vector2(pos[1]*s + offsetX, pos[2]*s + offsetY))
        lineP(UnitGui, Vector2(0,0))
    end
end

local hideMinimap = function()
    if MinimapGui then Gui.move(MinimapGui, 10000, 10000) end
    if BorderGui then Gui.move(BorderGui, 10000, 10000) end
end

local showMinimap = function()
    if BorderGui then Gui.move(BorderGui, 0, 0) end
end

local hideMap = function()
    if MapGui then Gui.move(MapGui, 10000, 10000) end
end

local hideUnits = function()
    if UnitGui then Gui.move(UnitGui, 10000, 10000) end
end


function mod.update(dt)
    -- For D2 Map
    local p
    local pos
    -- Get player
    if world then
        if Managers.player then p = Managers.player:local_player(1) end
        if p and p.player_unit then pos = Unit.local_position(p.player_unit, 1) end
        if not pos then clearMap() end
    end
    local sX = pos and (pos[1]*s + MMoffsetX) or nil
    local sY = pos and (-pos[2]*s + MMoffsetY) or nil
    -- Move map
    if world then
        if MapGui and pos and activeMap == "Map" then 
            Gui.move(MapGui, pos[1]*s + offsetX, -pos[2]*s + offsetY)
            if UnitGui and pos then Gui.move(UnitGui, pos[1]*s + offsetX, -pos[2]*s + offsetY) end
        end
        if MinimapGui and pos and activeMap == "Mini"  then
            Gui.move(MinimapGui, pos[1]*s + MMoffsetX + BoffsetX, -pos[2]*s + MMoffsetY + BoffsetY)
            if UnitGui and pos then Gui.move(UnitGui, pos[1]*s + MMoffsetX + BoffsetX, -pos[2]*s + MMoffsetY + BoffsetY) end
        end
    end
    -- Move units
    if activeMap ~= "None" then
        if unitSquares[1] and world and UnitGui then
            for i = 1, #unitSquares do
                local uPos
                if Unit.is_valid(units[i]) then uPos = Unit.local_position(units[i], 1) end
                if uPos then
                    local col = {unitColor[1], unitColor[2], unitColor[3], unitColor[4]}
                    local a = col[1]
                    local pX = -(uPos[1]-s/20.0)*s
                    local pY = (uPos[2]-s/20.0)*s
                    if activeMap == "Mini" and (pX + sX < 0 or pX + sX > borderSize or pY + sY < 0 or pY + sY > borderSize) then a = 0 end
                    lineUpdate(UnitGui, unitSquares[i], Vector2(pX, pY), Vector2(uDotSize, uDotSize), Color(a, col[2], col[3], col[4]))
                    
                end
            end
        end

        if MinimapGui then
            for i=1, #mapLines do
                local pX = mapLinesPX[i]
                local pY = mapLinesPY[i]
                if pX and pY and (pX + sX < 0 or pX + sX > borderSize or pY + sY < 0 or pY + sY > borderSize) then
                    Gui.destroy_rect(MinimapGui, mapLines[i])
                    table.remove(mapLines, i)
                    table.remove(mapLinesPX, i)
                    table.remove(mapLinesPY, i)
                    hMapLines = hMapLines + 1
                    table.insert(hMapLinesPX, pX)
                    table.insert(hMapLinesPY, pY)
                end
            end
            for i=1, hMapLines do
                local pX = hMapLinesPX[i]
                local pY = hMapLinesPY[i]
                if pX and pY and (pX + sX > 0 and pX + sX < borderSize and pY + sY > 0 and pY + sY < borderSize) then
                    lineCreate(mapLines, MinimapGui, Vector2(pX, pY, 0), Vector2(mDotSize, mDotSize), Color(mapColor[1], mapColor[2], mapColor[3], mapColor[4]))
                    hMapLines = hMapLines - 1
                    table.remove(hMapLinesPX, i)
                    table.remove(hMapLinesPY, i)
                    table.insert(mapLinesPX, pX)
                    table.insert(mapLinesPY, pY)
                end
            end
        end
    end
end


mod:hook_safe("UnitSpawnerManager", "_spawn_unit_with_extensions", function(self, unit_name, unit_template_name, position, rotation, material, game_object_data, ...)
    -- mod:echo(unit_template_name)

end)

mod:hook_safe("UnitSpawnerManager", "_add_network_unit", function(self, unit, game_object_id, is_husk)
    -- mod:echo(unit)
    local name = Unit.get_data(unit, "unit_name")
    -- mod:echo(name)
    -- mod:dtf(data, "dump", 6)
    -- mod:echo("Add")
    table.insert(units, unit)
    -- table.insert(unitColors, unitColor)
    table.insert(unitSizes, 1)
    -- if ScriptUnit.has_extension(unit, "health_station_system") then table.insert(unitColors, Vector3Box(0,0,255)) table.insert(unitSizes, 2)
    -- elseif ScriptUnit.has_extension(unit, "mission_objective_system") then table.insert(unitColors, Vector3Box(0,255,0)) table.insert(unitSizes, 2)
    -- elseif ScriptUnit.has_extension(unit, "servo_skull_system") then table.insert(unitColors, Vector3Box(0,255,0)) table.insert(unitSizes, 2)
    -- elseif ScriptUnit.has_extension(unit, "corruptor_arm_system") then table.insert(unitColors, Vector3Box(0,255,0)) table.insert(unitSizes, 2)
    -- elseif ScriptUnit.has_extension(unit, "corruptor_system") then table.insert(unitColors, Vector3Box(0,255,0)) table.insert(unitSizes, 2)
    -- elseif ScriptUnit.has_extension(unit, "luggable_system") then table.insert(unitColors, Vector3Box(0,255,0)) table.insert(unitSizes, 2)
    -- elseif ScriptUnit.has_extension(unit, "mission_objective_zone_scannable_system") then table.insert(unitColors, Vector3Box(0,200,50)) table.insert(unitSizes, 2)
    -- elseif ScriptUnit.has_extension(unit, "chest_system") then table.insert(unitColors, Vector3Box(255,255,0)) table.insert(unitSizes, 2)
    -- elseif ScriptUnit.has_extension(unit, "pickup_system") then table.insert(unitColors, Vector3Box(255,255,0)) table.insert(unitSizes, 1)
    -- elseif ScriptUnit.has_extension(unit, "respawn_beacon_system") then table.insert(unitColors, Vector3Box(120,70,0)) table.insert(unitSizes, 2)
    -- elseif ScriptUnit.has_extension(unit, "liquid_area_system") then table.insert(unitColors, Vector3Box(150,0,0)) table.insert(unitSizes, 3)
    -- elseif ScriptUnit.has_extension(unit, "boss_system") then table.insert(unitColors, Vector3Box(255,0,0)) table.insert(unitSizes, 2.5)
    -- elseif ScriptUnit.has_extension(unit, "hazard_prop_system") then table.insert(unitColors, Vector3Box(255,50,0)) table.insert(unitSizes, 1.5)
    -- elseif ScriptUnit.has_extension(unit, "moveable_platform_system") then table.insert(unitColors, Vector3Box(0,255,0)) table.insert(unitSizes, 3)
    -- elseif ScriptUnit.has_extension(unit, "unit_data_system") then
    --     local data = ScriptUnit.has_extension(unit, "unit_data_system")
    --     if data:breed() then
    --         local n = data:breed().name
    --         local t = data:breed().tags
    --         if n == "human" then table.insert(unitColors, Vector3Box(0,0,255)) table.insert(unitSizes, 1)
    --         elseif t.special then 
    --             table.insert(unitColors, Vector3Box(100,0,255)) table.insert(unitSizes, 1.5)
    --         elseif t.elite then 
    --             table.insert(unitColors, Vector3Box(255,255,0)) table.insert(unitSizes, 1.5)
    --         elseif t.minion then 
    --             table.insert(unitColors, Vector3Box(255,0,0)) table.insert(unitSizes, 1)
    --         else 
    --             table.insert(unitColors, Vector3Box(255,255,255)) table.insert(unitSizes, 1)
    --             mod:echo(n)
    --         end
    --         -- mod:dtf(data:breed(), "breed", 6)
    --     end

    -- else table.insert(unitColors, Vector3Box(255,255,255))  table.insert(unitSizes, 1) end --Unknown
    -- mod:echo(#units)
    if UnitGui then lineCreate(unitSquares, UnitGui, Vector2(0, 0)) end
end)

mod:hook_safe("UnitSpawnerManager", "_remove_network_unit", function(self, unit)
    for i, u in ipairs(units) do
        if u == unit then
            table.remove(units, i)
            if UnitGui then
                Gui.destroy_rect(UnitGui, unitSquares[i])
                table.remove(unitSquares, i)
                table.remove(unitColors, i)
                table.remove(unitSizes, i)
            end
        end
    end
    
end)



mod:command("map", "", function()
    genMap()
end)

mod:command("clear", "", function()
    clearMap()
end)

mod:command("nav", "", function()
    genNav()
    -- genMap()
    genMinimap()
    genMinimapBorder()
    genUnits()
    -- genPlayer()
end)


mod.mapToggle = function()
    if Managers.input:cursor_active() then return end -- If chat is open, return
    if not Managers.world:world("level_world") then return end
    if not mapA[1] then genNav() genUnits() end
    if activeMap == "None" then showMinimap() if not MinimapGui then genMinimap() genMinimapBorder() end activeMap = "Mini"
    elseif activeMap == "Mini" then hideMinimap() if not MapGui then genMap() end activeMap = "Map"
    else hideMap() hideUnits() activeMap = "None"
    end
end


local changeSize = function(size)
    s = size
    if world and MapGui then World.destroy_gui(world, MapGui) end
    if world and MinimapGui then World.destroy_gui(world, MinimapGui) end
    if world and BorderGui then World.destroy_gui(world, BorderGui) end
    MapGui = nil
    MinimapGui = nil
    BorderGui = nil
    if activeMap == "Mini" then activeMap = "None"
    elseif activeMap == "Map" then activeMap = "Mini"
    end
    mod.mapToggle()
end



mod.zoomIn = function()
    if s < 10 then changeSize(s+1) end
end
mod.zoomOut = function()
    if s > 2 then changeSize(s-1) end
end

mod:command("size", "", function()
    changeSize(10)
end)




















-- local line = function (gui, p1, p2, layer, line_width, color)
--     line_width = line_width or 3
--     layer = layer or 1

--     local xd = p2.x - p1.x
--     local yd = p2.y - p1.y
--     local angle = -math.atan2(yd, xd)
--     local size = Vector2(math.sqrt(xd * xd + yd * yd), line_width)
--     local transform = Rotation2D(p1, angle)

--     table.insert(mapLines, Gui.rect_3d(gui, transform, Vector2(0, 0), layer, size, color))
-- end
-- local line = function (gui, p1, p2, layer, line_width, color)
--     line_width = line_width or 3
-- 	layer = layer or 1

-- 	local xd = p2.x - p1.x
-- 	local yd = p2.y - p1.y
-- 	local angle = -math.atan2(yd, xd)
-- 	local size = Vector2(math.sqrt(xd * xd + yd * yd), line_width)
-- 	local transform = Rotation2D(p1, angle)

-- 	table.insert(mapLines, Gui.rect_3d(gui, transform, Vector2(0, 0), layer, size, color))
-- end


-- local lineU = function (ID, gui, p1, p2, layer, line_width, color)
--     line_width = line_width or 3
-- 	layer = layer or 1

-- 	local xd = p2.x - p1.x
-- 	local yd = p2.y - p1.y
-- 	local angle = -math.atan2(yd, xd)
-- 	local size = Vector2(math.sqrt(xd * xd + yd * yd), line_width)
-- 	local transform = Rotation2D(p1, angle)

-- 	Gui.update_rect_3d(gui, ID, transform, Vector2(0, 0), layer, size, color)
-- end



-- First version
-- mod:command("map", "", function()
--     if not world then world = Managers.world:world("level_world") end
--     if not gui and world then gui = World.create_screen_gui(world, 0, 0) end
--     -- -- ScriptGui.hud_line(gui, Vector2(0, 0), Vector2(100, 100), 1, 10, {255,255,255,255})
--     if mapA[1] then
--         for i=1, #mapA-1 do
--             local v1 = mapA[i]:unbox()
--             local v2 = mapA[i+1]:unbox()
--             ScriptGui.hud_line(gui, Vector2(v1[1]*10.0 + 500, v1[2]*10.0 + 500), Vector2(v2[1]*10.0 + 500, v2[2]*10.0 + 500), 1, 1, {255,255,255,255})
--         end
--     end
-- end)

-- mod:command("player", "", function()
--     genPlayer()
-- end)




-- mod:command("map2", "2D map. May crash!", function()
--     if not world then world = Managers.world:world("level_world") end
--     if not gui and world then gui = World.create_screen_gui(world, 0, 0) end
--     -- -- ScriptGui.hud_line(gui, Vector2(0, 0), Vector2(100, 100), 1, 10, {255,255,255,255})
--     if mapA[1] then
--         for i=1, #mapA do
--             local t = Gui.triangle(gui, mapA[i]:unbox(), mapB[i]:unbox(), mapC[i]:unbox(), 1)
--             table.insert(mapTriangles, t)
--         end
--     end
-- end)


-- mod:command("map3", "3D map. May crash!", function()
--     if not world then world = Managers.world:world("level_world") end
--     if not gui and world then gui = World.create_world_gui(world, Matrix4x4.identity(), 1, 1) end
--     -- -- ScriptGui.hud_line(gui, Vector2(0, 0), Vector2(100, 100), 1, 10, {255,255,255,255})
--     if gui and mapA[1] then
--         for i=1, #mapA do
--             local t = Gui.triangle(gui, mapA[i]:unbox(), mapB[i]:unbox(), mapC[i]:unbox(), 1)
--             mod:echo(t)
--             table.insert(mapTriangles, t)
--         end
--     end
-- end)




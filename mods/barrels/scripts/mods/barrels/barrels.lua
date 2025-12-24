local mod           = get_mod("barrels")
local TextUtilities = require("scripts/utilities/ui/text")

local function glyph_for(col)
  return TextUtilities.apply_color_to_text("", col)
end

local function colour_for_type(t)
  if t == "explosive_fire_barrel"      then return Color.ui_red_light(255, true)        end
  if t == "explosive_explosion_barrel" then return Color.citadel_dorn_yellow(255, true) end
  if t == "explosive_gas_barrel"       then return Color.green_yellow(255, true)        end
  return Color.citadel_jokaero_orange(255, true)
end

local function player_from_unit(unit)
  if not unit then return end
  for _, p in pairs(Managers.player:players()) do
    if p.player_unit == unit then
      return p
    end
  end
end

local function overlay(col, txt)
  mod:notify(glyph_for(col) .. " " .. txt, 4)
end

local function get_barrel_type(damage_profile, unit)
  if damage_profile and damage_profile.name then
    local name = damage_profile.name
    if name:find("fire_barrel")      then return "explosive_fire_barrel"      end
    if name:find("barrel_explosion") then return "explosive_explosion_barrel" end
  end
  local haz = ScriptUnit.has_extension(unit, "hazard_prop_system")
  if haz then
    if     haz._content == "fire"      then return "explosive_fire_barrel"
    elseif haz._content == "explosion" then return "explosive_explosion_barrel"
    elseif haz._content == "gas"       then return "explosive_gas_barrel"
    end
  end
  return "explosive_common"
end


local kill_counter      = {}  -- attackerID -> int
local barrel_state_seen = {}  -- unit       -> "triggered"/"broken"

mod:hook_safe("StateGameplay", "on_enter", function()
  kill_counter      = {}
  barrel_state_seen = {}
end)


mod:hook(
  CLASS.AttackReportManager,
  "add_attack_result",
  function(func, self, damage_profile, victim, attacker, dir, pos, weak, dmg, result, atype, eff, ...)
    -- 1) Track any barrel-caused enemy deaths
    if result == "died"
       and damage_profile and damage_profile.name:find("barrel")
    then
      local p = player_from_unit(attacker)
      if p then
        local id = p:unique_id()
        kill_counter[id] = (kill_counter[id] or 0) + 1
      end
    end


    local haz = ScriptUnit.has_extension(victim, "hazard_prop_system")
    if haz then
      local state  = haz._current_state           -- "triggered" or "broken"
      local btype  = get_barrel_type(damage_profile, victim)
      local colour = colour_for_type(btype)
      local ply    = player_from_unit(attacker)
      -- 中文翻译：玩家名默认为"某人"
      local name   = (ply and ply:name()) or "某人"
      local barrel = mod:localize(btype)

      if state == "triggered" and barrel_state_seen[victim] ~= "triggered" then
        -- 中文翻译：点燃通知
        overlay(colour, string.format("%s 点燃了 %s", name, barrel))
        barrel_state_seen[victim] = "triggered"

      elseif state == "broken" and barrel_state_seen[victim] ~= "broken" then
        local kills = ply and kill_counter[ply:unique_id()] or 0
        -- 中文翻译：引爆通知
        local msg   = string.format("%s 引爆了 %s", name, barrel)

        if kills > 0 then
          -- 中文翻译：击杀数显示（中文不需要复数形式）
          msg = msg .. string.format("（%d击杀）", kills)
        end

        overlay(colour, msg)
        kill_counter[ply and ply:unique_id() or ""] = 0
        barrel_state_seen[victim] = "broken"
      end


    elseif (result == "died" or result == "wounded" or result == "ledge")
       and damage_profile and damage_profile.name:find("barrel")
    then
      local atk = player_from_unit(attacker)
      local vic = player_from_unit(victim)
      if atk and vic and atk ~= vic then
        local colour = colour_for_type(get_barrel_type(damage_profile, attacker))
        -- 中文翻译：炸飞玩家通知
        overlay(colour, string.format("%s 炸飞了 %s！", atk:name(), vic:name()))
      end
    end

    return func(self, damage_profile, victim, attacker, dir, pos, weak, dmg, result, atype, eff, ...)
  end
)

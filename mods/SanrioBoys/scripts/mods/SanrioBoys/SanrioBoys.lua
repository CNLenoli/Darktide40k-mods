local mod = get_mod("SanrioBoys")
local MissionUtilities = require("scripts/utilities/ui/mission")
local MissionBoardViewSettings = require("scripts/ui/views/mission_board_view/mission_board_view_settings")
local MissionTemplates = require("scripts/settings/mission/mission_templates")

local characters = {
	enemy_nemesis_wolfer_a = {
		image = "https://i0.hdslb.com/bfs/new_dyn/b669b1fe726872429a8769c96ab5a5508360100.jpg",
		texture = nil,
		name = "沃尔弗队长·123",
		original = "enemy_nemesis_wolfer_a",
	},
	enemy_wolfer_adjutant_a = {
		image = "https://i0.hdslb.com/bfs/new_dyn/baf809eae7d7e11aa92cba66ec74af8c8360100.jpg",
		texture = nil,
		name = "莫比斯六团通讯官A·3121",
		original = "enemy_wolfer_adjutant_a",
	},
	enemy_wolfer_adjutant_b = {
		image = "https://i0.hdslb.com/bfs/new_dyn/384d5b863873ac8fc524172d51baa95d8360100.jpg",
		texture = nil,
		name = "莫比斯六团通讯官B·15124123",
		original = "enemy_wolfer_adjutant_b",
	},
	explicator_a = {
		image = "https://i0.hdslb.com/bfs/new_dyn/af08fc2fb5bea41d5f25e464cd5903678360100.png",
		texture = nil,
		name = "佐拉·莱妮娅",
		original = "explicator_a",
	},
	interrogator_a = {
		image = "https://i0.hdslb.com/bfs/new_dyn/14522f3469ef0c67a87f5118fe0eb83b8360100.jpg",
		texture = nil,
		name = "审讯者兰尼克·莱妮娅",
		original = "interrogator_a",
	},
	pilot_a = {
		image = "https://i0.hdslb.com/bfs/new_dyn/6885e81ff2a463629de49db72cc20a568360100.png",
		texture = nil,
		name = "女武神马佐齐·莱妮娅",
		original = "pilot_a",
	},
	sergeant_a = {
		image = "https://i0.hdslb.com/bfs/new_dyn/0219fe4ea777c859d78bce9ac9ba66448360100.png",
		texture = nil,
		name = "军士长莫罗·3231323",
		original = "sergeant_a",
	},
	sergeant_b = {
		image = "https://i0.hdslb.com/bfs/new_dyn/99783d4a300e360968fa48dc878c74128360100.jpg",
		texture = nil,
		name = "军士长莫罗·莱妮娅",
		original = "sergeant_b",
	},
	shipmistress_a = {
		image = "https://i0.hdslb.com/bfs/new_dyn/1e6a43d265c31397db41e1a38cd38c2c8360100.png",
		texture = nil,
		name = "布拉姆斯女舰长",
		original = "shipmistress_a",
	},
	tech_priest_a = {
		image = "https://i0.hdslb.com/bfs/new_dyn/1e6a43d265c31397db41e1a38cd38c2c8360100.png",
		texture = nil,
		name = "科技牧师海德昂·莱妮娅",
		original = "tech_priest_a",
	},
	enginseer_a = {
		image = "https://i0.hdslb.com/bfs/new_dyn/28750fb0b35308d7b5782696ac1756f08360100.png",
		texture = nil,
		name = "科技牧师凯克斯KX-8·莱妮娅",
		original = "enginseer_a",
	},
}
--找不到31号升降梯NPC的代码
--NPC名称代码位置：dialogue_speaker_voice_settings.lua
--barber_a 
--captain_twin_male_a 双子连长
--captain_twin_female_a 双子连长
--crowd_a
--enemy_nemesis_wolfer_a 沃尔弗队长 贸易区 HL-70-04
--enemy_wolfer_adjutant_a 沃尔弗副官A 贸易区 HL-70-04
--enemy_wolfer_adjutant_b 沃尔弗副官B 贸易区 HL-70-04
--enginseer_a 科技牧师凯克斯KX-8、窄道6-19
--explicator_a 佐拉 奥都斯攻势、奥布里维姆监测站、HL16-11隘口站、18-66/a水仓群、TM8-707法庭密牢、唐克雷德堡垒、隘口后勤处
--interrogator_a 审讯者兰尼克 奥都斯攻势
--pilot_a 女武神马佐齐 塞科拉克斯档案馆、D-17精炼厂、154/2f通讯站、TRS-150中继站
--purser_a
--sergeant_a 军士长莫罗 HL1736电力矩阵、HL17-36冶炼厂大楼 、塞科拉克斯档案馆、D-17精炼厂、巴洛斯飞地、HL-17-36货运站、TM8-707法庭密牢、德雷克居住区、154/2f通讯站、尖塔区-13赃物库、隘口后勤处、TRS-150中继站
--sergeant_b 军士长莫罗 贸易区HL-70-04
--servitor_male_a
--servitor_female_a
--shipmistress_a 布拉姆斯女舰长 贸易区 HL-70-04
--tech_priest_a 科技牧师海德昂 奥布里维姆监测站、HL17-36冶炼厂大楼、HL16-11隘口站、HL-17-36货运站、德雷克居住区、154/2f通讯站、隘口后勤处、窄道6-19
--training_ground_psyker_a
--veteran_male_c
--vocator_a

for _name, character in pairs(characters) do
	character.texture = Managers.url_loader:load_texture(character.image):next(function(data)
		character.texture = data.texture
	end)
end

mod:hook("HudElementMissionSpeakerPopup", "_mission_speaker_start", function(func, self, _name_text, _icon)
	local character = characters[self._speaker_name]
	if character then
		return func(self, character.name, character.texture)
	end
	return func(self, _name_text, _icon)
end)

mod:hook_safe("MissionBoardView", "_fetch_success", function(self, data)
	local missions = data.missions
	local narrative_mission = MissionUtilities.get_latest_narrative_mission(missions)
	local mission_giver = narrative_mission and narrative_mission.missionGiver
	local character = characters[mission_giver]
	if character then
		self._widgets_by_name.story_mission_view_button_frame.style.char.material_values.main_texture =
			character.texture
		self._widgets_by_name.story_mission_view_button_frame.style.char.size = {
			120,
			120,
		}
	end
end)

mod:hook_safe("MissionBoardView", "_set_selected_quickplay", function(self)
	local vo_profile = MissionBoardViewSettings.quickplay_vo_profile
	local character = characters[vo_profile]

	local widget = self._widgets_by_name.objective_1
	widget.dirty = true
	widget.visible = true
	local content = widget.content
	local style = widget.style

	-- content.speaker_icon = character.textures
	content.speaker_text = "/ " .. character.name

	if not style.speaker_icon.material_values then
		style.speaker_icon.material_values = {}
	end
	style.speaker_icon.material_values.texture_map = character.texture
end)

mod:hook_safe("MissionBoardView", "_set_selected_mission", function(self, mission, move_gamepad_cursor, is_flash)
	local mission_template = MissionTemplates[mission.map]
	local vo_profile = mission.missionGiver or mission_template.mission_brief_vo.vo_profile
	local character = characters[vo_profile]

	local widget = self._widgets_by_name.objective_1
	widget.dirty = true
	widget.visible = true

	local content = widget.content
	local style = widget.style

	-- content.speaker_icon = character.material_small
	content.speaker_text = "/ " .. character.name

	if not style.speaker_icon.material_values then
		style.speaker_icon.material_values = {}
	end
	style.speaker_icon.material_values.texture_map = character.texture
end)

local mod = get_mod("LoadingFix")

local CharacterSelectPassTemplates = require("scripts/ui/pass_templates/character_select_pass_templates")
local UIWidget = require("scripts/managers/ui/ui_widget")
local UIWidgetGrid = require("scripts/ui/widget_logic/ui_widget_grid")
mod:hook_origin(CLASS.MainMenuView, "_sync_character_slots", function(self)
	self:_destroy_character_grid()

	self._character_slot_spawn_id = 0

	local profiles = self._character_profiles
	local num_characters = profiles and #profiles or 0
	local grid_direction = "down"
	local grid_scenegraph_id = "character_grid_start"
	local char_list = {}

	for i = 1, num_characters do
		local profile = profiles[i]
		local archetype = profile.archetype
		--print(table.tostring(profile))
		if archetype.name ~= "ogryn" then
			local widget_definition = UIWidget.create_definition(
				CharacterSelectPassTemplates.character_select,
				"character_grid_content_pivot",
				nil,
				CharacterSelectPassTemplates.character_create_size
			)

			self._character_slot_spawn_id = self._character_slot_spawn_id + 1

			local widget_name = "character_slot_" .. self._character_slot_spawn_id
			local widget = self:_create_widget(widget_name, widget_definition)
			local widget_content = widget.content

			widget_content.profile = profile

			if profile then
				self:_set_player_profile_information(profile, widget)
				Managers.event:trigger("event_main_menu_load_profile", profile)
			end

			char_list[#char_list + 1] = widget
		else
			mod:notify("Ogryn profile detected, skipping character display for this profile.")
		end

		local grid = UIWidgetGrid:new(char_list, char_list, self._ui_scenegraph, grid_scenegraph_id, grid_direction, {
			0,
			0,
		})
		local scrollbar_widget = self._widgets_by_name.character_grid_scrollbar
		local grid_content_scenegraph_id = "character_grid_content_pivot"
		local interaction_scenegraph_id = "character_grid_interaction"

		grid:assign_scrollbar(scrollbar_widget, grid_content_scenegraph_id, interaction_scenegraph_id)
		grid:set_scrollbar_progress(0)

		self._character_list_widgets = char_list
		self._character_list_grid = grid
		self._selected_profile = nil
	end
end)

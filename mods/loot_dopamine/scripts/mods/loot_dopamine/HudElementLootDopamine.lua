local mod = get_mod("loot_dopamine")

local UIWorkspaceSettings = require("scripts/settings/ui/ui_workspace_settings")
local UIWidget = require("scripts/managers/ui/ui_widget")
local WalletSettings = require("scripts/settings/wallet_settings")
local TextUtils = require("scripts/utilities/ui/text")

local font_size_anim = 140
local size = { 60, 40 }
local sizeAnim = { 1000, font_size_anim }
local currency_info_size = { 110, 33 }

local function generate_currency_passes(currency_texture)
	return {
		{
			pass_type = "rect",
			style_id = "reward_background",
			style = {
				color = { 200, 0, 0, 0 },
			},
		},
		{
			pass_type = "texture",
			style_id = "reward_gradient",
			value = "content/ui/materials/gradients/gradient_vertical",
			style = {
				color = { 32, 169, 211, 158 },
				offset = { 0, 0, 1 },
			},
		},
		{
			pass_type = "texture",
			style_id = "reward_frame",
			value = "content/ui/materials/frames/frame_tile_2px",
			style = {
				scale_to_material = true,
				color = Color.terminal_frame(255, true),
				offset = { 0, 0, 2 },
			},
		},
		{
			pass_type = "texture",
			style_id = "reward_icon",
			value = currency_texture,
			style = {
				horizontal_alignment = "right",
				vertical_alignment = "center",
				size = { 28, 20 },
				offset = { 0, 0, 3 },
			},
		},
		{
			pass_type = "text",
			style_id = "reward_text",
			value = "0",
			value_id = "amount_id",
			style = {
				font_size = 20,
				font_type = "proxima_nova_bold",
				text_horizontal_alignment = "right",
				text_vertical_alignment = "center",
				text_color = Color.terminal_text_body(255, true),
				offset = { -28, 0, 3 },
			},
		},
	}
end

local scenegraph_definition = {
	screen = UIWorkspaceSettings.screen,
	animContainer = {
		parent = "screen",
		vertical_alignment = "center",
		horizontal_alignment = "center",
		size = sizeAnim,
		position = { 0, 0, 10 },
	},
	totalsContainer = {
		parent = "screen",
		vertical_alignment = "top",
		horizontal_alignment = "center",
		size = { 250, 80 },
		position = { 0, 50, 10 },
	},
	plasteelTotal = {
		parent = "totalsContainer",
		vertical_alignment = "top",
		horizontal_alignment = "center",
		size = currency_info_size,
		position = { -60, 0, 1 },
	},
	diamantineTotal = {
		parent = "totalsContainer",
		vertical_alignment = "top",
		horizontal_alignment = "center",
		size = currency_info_size,
		position = { 60, 0, 1 },
	},
}

local styleAnimated = {
	line_spacing = 1.2,
	drop_shadow = true,
	font_type = "machine_medium",
	text_color = Color.terminal_text_header(255, true),
	size = sizeAnim,
	text_horizontal_alignment = "center",
	text_vertical_alignment = "bottom",
	offset = { 0, 0, 0 },
}

local outlineColor = Color.black(255, true)
local outlineOffset = 2

local widget_definitions = {
	animatedText = UIWidget.create_definition(
		{
			{
				value_id = "text",
				style_id = "text_outline_1",
				pass_type = "text",
				value = "",
				style = table.clone(styleAnimated),
			},
			{
				value_id = "text",
				style_id = "text_outline_2",
				pass_type = "text",
				value = "",
				style = table.clone(styleAnimated),
			},
			{
				value_id = "text",
				style_id = "text_outline_3",
				pass_type = "text",
				value = "",
				style = table.clone(styleAnimated),
			},
			{
				value_id = "text",
				style_id = "text_outline_4",
				pass_type = "text",
				value = "",
				style = table.clone(styleAnimated),
			},
			{
				value_id = "text",
				style_id = "text",
				pass_type = "text",
				value = "",
				style = styleAnimated,
			},
		},
		"animContainer"
	),
	plasteelTotal = UIWidget.create_definition(
		generate_currency_passes("content/ui/materials/icons/currencies/plasteel_small"),
		"plasteelTotal",
		nil,
		currency_info_size
	),
	diamantineTotal = UIWidget.create_definition(
		generate_currency_passes("content/ui/materials/icons/currencies/diamantine_small"),
		"diamantineTotal",
		nil,
		currency_info_size
	),
}

local HudElementLootDopamine = class("HudElementLootDopamine", "HudElementBase")

HudElementLootDopamine.init = function(self, parent, draw_layer, start_scale)
	HudElementLootDopamine.super.init(self, parent, draw_layer, start_scale, {
		scenegraph_definition = scenegraph_definition,
		widget_definitions = widget_definitions,
	})
	
	self.timer = 0
	self.timer_running = false
	self.timer_percentage = 0
	self.duration_seconds = 2.0
	self.current_text = ""
	self.current_color = nil
	
	self.totals_timer = 0
	self.totals_timer_running = false
	self.totals_duration_seconds = 3.0
	self.totals_alpha = 0

	mod.show_floating_text = function(material_type, material_size, amount)
		local wallet_settings = WalletSettings[material_type]
		
		if material_type == "event_material" then
			local live_event_manager = Managers.live_event
			if live_event_manager then
				wallet_settings = live_event_manager:get_active_event_wallet_settings()
			end
			
			if wallet_settings then
				local material_name = "Event Material"
				if wallet_settings.pickup_localization_by_size and wallet_settings.pickup_localization_by_size[material_size] then
					material_name = Localize(wallet_settings.pickup_localization_by_size[material_size])
				elseif wallet_settings.display_name then
					material_name = Localize(wallet_settings.display_name)
				end
				local text = string.format("+%d %s", amount, material_name)
				self.current_color = mod.event_material_color
				self.current_text = text
				self:_start_animation()
				return
			end
		end
		
		if not wallet_settings then
			return
		end

		local material_name = Localize(wallet_settings.display_name)
		local text = string.format("+%d %s", amount, material_name)
		
		if material_type == "plasteel" then
			self.current_color = mod.plasteel_color
		elseif material_type == "diamantine" then
			self.current_color = mod.diamantine_color
		else
			self.current_color = mod.anim_color
		end

		self.current_text = text
		self:_start_animation()
		
		if mod:get("show_totals") and material_type ~= "event_material" then
			self:_show_totals(material_type, amount)
		end
	end
	
	mod.show_event_material_text = function(material_size, material_value, optional_notification_settings)
		local live_event_manager = Managers.live_event
		local event_material_settings = nil
		
		if live_event_manager then
			event_material_settings = live_event_manager:get_active_event_wallet_settings()
		end
		
		local material_name = "Event Material"
		local pickup_localization_by_size = nil
		
		if optional_notification_settings and optional_notification_settings.pickup_localization_by_size then
			pickup_localization_by_size = optional_notification_settings.pickup_localization_by_size
		elseif event_material_settings and event_material_settings.pickup_localization_by_size then
			pickup_localization_by_size = event_material_settings.pickup_localization_by_size
		end
		
		if material_size and type(material_size) == "string" and pickup_localization_by_size then
			local localization_key = pickup_localization_by_size[material_size]
			
			if localization_key then
				material_name = Localize(localization_key)
			elseif event_material_settings and event_material_settings.display_name then
				material_name = Localize(event_material_settings.display_name)
			end
		elseif event_material_settings and event_material_settings.display_name then
			material_name = Localize(event_material_settings.display_name)
		end
		
		local text = string.format("+%d %s", material_value, material_name)
		self.current_color = mod.event_material_color
		self.current_text = text
		self:_start_animation()
	end
	
	local plasteel_widget = self._widgets_by_name.plasteelTotal
	local diamantine_widget = self._widgets_by_name.diamantineTotal
	plasteel_widget.visible = false
	diamantine_widget.visible = false

	mod.apply_widget_settings = function()
		local font_size = mod.label_size
		size[2] = font_size
		local widgets = self._widgets_by_name
		local widget = widgets.animatedText
		
		widget.style.text.font_size = font_size
		widget.style.text_outline_1.font_size = font_size
		widget.style.text_outline_2.font_size = font_size
		widget.style.text_outline_3.font_size = font_size
		widget.style.text_outline_4.font_size = font_size
		
		widget.style.text_outline_1.text_color = outlineColor
		widget.style.text_outline_2.text_color = outlineColor
		widget.style.text_outline_3.text_color = outlineColor
		widget.style.text_outline_4.text_color = outlineColor
		
		local anim_offset = mod.anim_offset
		widget.style.text.offset[1] = anim_offset[1]
		widget.style.text.offset[2] = anim_offset[2]
		widget.style.text.offset[3] = anim_offset[3]
		
		widget.style.text_outline_1.offset[1] = anim_offset[1] - outlineOffset
		widget.style.text_outline_1.offset[2] = anim_offset[2]
		widget.style.text_outline_1.offset[3] = anim_offset[3] - 1
		
		widget.style.text_outline_2.offset[1] = anim_offset[1] + outlineOffset
		widget.style.text_outline_2.offset[2] = anim_offset[2]
		widget.style.text_outline_2.offset[3] = anim_offset[3] - 1
		
		widget.style.text_outline_3.offset[1] = anim_offset[1]
		widget.style.text_outline_3.offset[2] = anim_offset[2] - outlineOffset
		widget.style.text_outline_3.offset[3] = anim_offset[3] - 1
		
		widget.style.text_outline_4.offset[1] = anim_offset[1]
		widget.style.text_outline_4.offset[2] = anim_offset[2] + outlineOffset
		widget.style.text_outline_4.offset[3] = anim_offset[3] - 1
	end
	mod.apply_widget_settings()
end

HudElementLootDopamine._start_animation = function(self)
	self.timer_running = true
	self.timer = 0
	local widget = self._widgets_by_name.animatedText
	widget.alpha_multiplier = 1
	widget.content.text = self.current_text
	if self.current_color then
		widget.style.text.text_color = table.clone(self.current_color)
	end
end

HudElementLootDopamine._update_animation = function(self, dt)
	self.timer = self.timer + dt
	self.timer_percentage = self.timer / self.duration_seconds

	if self.timer > self.duration_seconds then
		self.timer_running = false
		self.timer = 0
		self.timer_percentage = 0
		self._widgets_by_name.animatedText.style.text.offset[2] = mod.anim_offset[2]
		self._widgets_by_name.animatedText.alpha_multiplier = 1
		self.current_text = ""
	end
end

HudElementLootDopamine._calc_anim_offset = function(self)
	local t = self.timer_percentage
	local multiplier = math.pow(2, self.timer_percentage * 5 + 2)
	return t * multiplier
end

HudElementLootDopamine._total_materials_collected = function(self, material_type, current_pickup_amount)
	local pickup_system = Managers.state.extension:system("pickup_system")
	local collected_materials = pickup_system:get_collected_materials()
	local small_value = Managers.backend:session_setting("craftingMaterials", material_type, "small", "value")
	local large_value = Managers.backend:session_setting("craftingMaterials", material_type, "large", "value")
	local small_count = collected_materials[material_type] and collected_materials[material_type].small or 0
	local large_count = collected_materials[material_type] and collected_materials[material_type].large or 0
	
	local total = small_count * small_value + large_count * large_value
	if current_pickup_amount and not pickup_system._is_server then
		total = total + current_pickup_amount
	end
	
	return TextUtils.format_currency(total)
end

HudElementLootDopamine._show_totals = function(self, current_material_type, current_pickup_amount)
	self.totals_timer_running = true
	self.totals_timer = 0
	
	local plasteel_widget = self._widgets_by_name.plasteelTotal
	local diamantine_widget = self._widgets_by_name.diamantineTotal
	
	local plasteel_amount = current_material_type == "plasteel" and current_pickup_amount or nil
	local diamantine_amount = current_material_type == "diamantine" and current_pickup_amount or nil
	
	plasteel_widget.content.amount_id = self:_total_materials_collected("plasteel", plasteel_amount)
	diamantine_widget.content.amount_id = self:_total_materials_collected("diamantine", diamantine_amount)
	
	plasteel_widget.visible = true
	diamantine_widget.visible = true
end

HudElementLootDopamine._update_totals_animation = function(self, dt)
	self.totals_timer = self.totals_timer + dt
	local t = self.totals_timer / self.totals_duration_seconds
	
	local plasteel_widget = self._widgets_by_name.plasteelTotal
	local diamantine_widget = self._widgets_by_name.diamantineTotal
	
	if t < 0.2 then
		self.totals_alpha = math.min(1, t * 5)
	elseif t > 0.8 then
		self.totals_alpha = math.max(0, 1 - (t - 0.8) * 5)
	else
		self.totals_alpha = 1
	end
	
	local base_y = 50
	local anim_y = base_y - math.sin(t * math.pi) * 20
	
	plasteel_widget.alpha_multiplier = self.totals_alpha
	diamantine_widget.alpha_multiplier = self.totals_alpha
	
	if t >= 1.0 then
		self.totals_timer_running = false
		self.totals_timer = 0
		plasteel_widget.visible = false
		diamantine_widget.visible = false
	end
end

HudElementLootDopamine.update = function(self, dt, t, ui_renderer, render_settings, input_service)
	HudElementLootDopamine.super.update(self, dt, t, ui_renderer, render_settings, input_service)

	local widget = self._widgets_by_name.animatedText

	if self.timer_running then
		self:_update_animation(dt)

		local anim_pos_y_offset = self:_calc_anim_offset()
		local alpha = 1

		if self.timer_percentage > 0.6 then
			local t = (self.timer_percentage - 0.6) * 2.5
			alpha = 1 - t
		end

		local anim_font_scale = math.min(1, anim_pos_y_offset * 6.6)
		local font_size = mod.label_size * anim_font_scale
		widget.style.text.font_size = font_size
		widget.style.text_outline_1.font_size = font_size
		widget.style.text_outline_2.font_size = font_size
		widget.style.text_outline_3.font_size = font_size
		widget.style.text_outline_4.font_size = font_size
		
		local base_y = mod.anim_offset[2] - anim_pos_y_offset
		widget.style.text.offset[2] = base_y
		widget.style.text_outline_1.offset[2] = base_y
		widget.style.text_outline_2.offset[2] = base_y
		widget.style.text_outline_3.offset[2] = base_y - outlineOffset
		widget.style.text_outline_4.offset[2] = base_y + outlineOffset
		
		widget.alpha_multiplier = alpha
	end

	if self.current_text and self.current_text ~= "" then
		widget.content.text = self.current_text
	else
		widget.content.text = ""
	end
	
	if self.totals_timer_running then
		self:_update_totals_animation(dt)
	end
end

return HudElementLootDopamine


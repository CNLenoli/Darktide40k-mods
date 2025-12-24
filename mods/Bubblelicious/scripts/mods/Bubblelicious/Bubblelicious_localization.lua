local localizations = {
	mod_name = {
		en = "Bubblelicious",
		["zh-cn"] = "灵能护盾指示器"
	},
	mod_description = {
		en = "Adds a HUD indicator showing the psyker shield's remaining time and health",
		es = "Muestra en el HUD el tiempo y la salud restantes del escudo psíquico",
		de = "Zeigt im HUD die verbleibende Zeit und Gesundheit des Psioniker-Schildes",
		["zh-cn"] = "添加HUD指示器，显示灵能护盾的剩余时间和生命值"
	},
	behavior_settings = {
		en = "Behavior Settings",
		es = "Configuración de Comportamiento",
		de = "Verhaltenseinstellungen",
		["zh-cn"] = "行为设置"
	},
	show_as_non_psyker = {
		en = "Show for non-psyker",
		es = "Mostrar para no psíquicos",
		de = "Für Nicht-Psyker anzeigen",
		["zh-cn"] = "非灵能者显示"
	},
	only_my_shields = {
		en = "Only track my shields",
		es = "Solo rastrear mis escudos",
		de = "Nur meine Schilde verfolgen",
		["zh-cn"] = "仅追踪我的护盾"
	},
	prioritize_closest_shield = {
		en = "Prioritize closest shield",
		es = "Priorizar el escudo más cercano",
		de = "Nächstgelegenen Schild priorisieren",
		["zh-cn"] = "优先显示最近护盾"
	},
	effect_settings = {
		en = "FX Settings",
		es = "Configuración de FX",
		de = "FX-Einstellungen",
		["zh-cn"] = "特效设置"
	},
	hud_element_scale = {
		en = "HUD element size",
		es = "Tamaño del elemento HUD",
		de = "HUD-Elementgröße",
		["zh-cn"] = "HUD元素大小"
	},
	hud_element_scale_tooltip = {
		en = "Default: 100",
		es = "Predeterminado: 100",
		de = "Standardeinstellung: 100",
		["zh-cn"] = "默认: 100"
	},
	color_shift_enabled = {
		en = "HUD element color shifting",
		es = "Cambio de color del elemento HUD",
		de = "HUD-Element Farbwechsel",
		["zh-cn"] = "HUD元素颜色变化"
	},
	color_shift_enabled_tooltip = {
		en = "HUD element border color changes based on the shield's health",
		es = "El borde del HUD cambia de color según la vida del escudo",
		de = "Der HUD-Rahmen wechselt die Farbe je nach HP des Schilds",
		["zh-cn"] = "HUD元素边框颜色根据护盾生命值变化"
	},
	reflect_status_enabled = {
		en = "Shield color change",
		es = "Cambio de color del escudo",
		de = "Schildfarbenänderung",
		["zh-cn"] = "护盾颜色变化",
	},
	reflect_status_enabled_tooltip = {
		en = "Enables a colored floor outline or changes shield color based on remaining shield hp",
		es = "Activa un contorno de color o cambia el color del escudo según su vida",
		de = "Aktiviert einen farbigen Umriss oder ändert die Schildfarbe je nach Trefferpunkten",
		["zh-cn"] = "根据剩余护盾生命值启用彩色地面轮廓或改变护盾颜色",
	},
	border_pulse_enabled = {
		en = "Indicator border pulse",
		es = "Pulso del indicador",
		de = "HUD-Anzeigepuls",
		["zh-cn"] = "指示器边框脉动效果"
	},
	border_pulse_enabled_tooltip = {
		en = "Enables a pulsing effect around the indicator's border",
		es = "Activa un efecto de pulso alrededor del borde del indicador",
		de = "Aktiviert einen pulsierenden Effekt um den Rand der Anzeige",
		["zh-cn"] = "启用指示器边框周围的脉动效果"
	},
	glow_threshold = {
		en = "Border glow threshold",
		es = "Umbral de brillo del borde",
		de = "Anzeige-Glühschwelle",
		["zh-cn"] = "边框发光阈值"
	},
	glow_threshold_tooltip = {
		en = "Sets when the indicator's border glow/pulse activates, based on remaining HP",
		es = "Define con cuánta vida restante se activa el resplandor/pulso del borde del indicador",
		de = "Aktiviert Leuchten/Pulsieren des HUD-Rahmens ab bestimmtem Rest-Leben",
		["zh-cn"] = "根据剩余生命值设置指示器边框发光/脉动效果的激活阈值"
	},
	audio_settings = {
		en = "Audio Settings",
		es = "Configuración de Audio",
		de = "Audioeinstellungen",
		["zh-cn"] = "音频设置"
	},
	voiceline_enabled = {
		en = "Shield failing psyker voiceline",
		es = "Línea de voz de psíquico con escudo débil",
		de = "Psioniker-Sprachzeile bei niedrigem Schild",
		["zh-cn"] = "护盾失效灵能者语音"
	},
	voiceline_enabled_tooltip = {
		en = "Enables audio playback of the psyker's shield failing voiceline",
		es = "Activa la reproducción de la línea de voz de escudo en fallo del psíquico",
		de = "Aktiviert die Wiedergabe der Stimme für den fehlschlagenden Schild des Psykers",
		["zh-cn"] = "启用灵能者护盾失效时的语音播放"
	},
	vline_threshold = {
		en = "Shield failing voiceline threshold",
		es = "Umbral de activación de línea de voz por escudo débil",
		de = "Schwellenwert für Sprachzeile bei niedrigem Schild",
		["zh-cn"] = "护盾失效语音触发阈值"
	},
	vline_threshold_tooltip = {
		en = "Sets when the shield failing voiceline should be played, based on remaining HP",
		es = "Define cuándo se reproducirá la línea de voz de escudo en fallo, según la vida restante del escudo",
		de = "Legt fest, wann die Stimme für den fehlschlagenden Schild basierend auf der verbleibenden Schild-HP abgespielt wird",
		["zh-cn"] = "根据护盾剩余生命值设置护盾失效语音的触发时机"
	},
	color_settings = {
		en = "Color Settings",
		es = "Ajustes de Color",
		de = "Farbeinstellungen",
		["zh-cn"] = "颜色设置"
	},
	custom_colors_enabled = {
		en = "Use custom colors",
		es = "Usar colores personalizados",
		de = "Eigene Farben verwenden",
		["zh-cn"] = "使用自定义颜色"
	},
	start_color = {
		en = "Starting Color (100%% HP)",
		es = "Color Inicial (100%% HP)",
		de = "Startfarbe (100%% HP)",
		["zh-cn"] = "起始颜色 (100%% 生命值)"
	},
	mid_color = {
		en = "Middle Color (50%% HP)",
		es = "Color Intermedio (50%% HP)",
		de = "Mittel-Farbe (50%% HP)",
		["zh-cn"] = "中间颜色 (50%% 生命值)"
	},
	end_color = {
		en = "Final Color (0%% HP)",
		es = "Color Final (0%% HP)",
		de = "Endfarbe (0%% HP)",
		["zh-cn"] = "最终颜色 (0%% 生命值)"
	},
	start_color_red = {
		en = "Red",
		es = "Rojo",
		de = "Rot",
		["zh-cn"] = "红色"
	},
	start_color_green = {
		en = "Green",
		es = "Verde",
		de = "Grün",
		["zh-cn"] = "绿色"
	},
	start_color_blue = {
		en = "Blue",
		es = "Azul",
		de = "Blau",
		["zh-cn"] = "蓝色"
	},
	mid_color_red = {
		en = "Red",
		es = "Rojo",
		de = "Rot",
		["zh-cn"] = "红色"
	},
	mid_color_green = {
		en = "Green",
		es = "Verde",
		de = "Grün",
		["zh-cn"] = "绿色"
	},
	mid_color_blue = {
		en = "Blue",
		es = "Azul",
		de = "Blau",
		["zh-cn"] = "蓝色"
	},
	end_color_red = {
		en = "Red",
		es = "Rojo",
		de = "Rot",
		["zh-cn"] = "红色"
	},
	end_color_green = {
		en = "Green",
		es = "Verde",
		de = "Grün",
		["zh-cn"] = "绿色"
	},
	end_color_blue = {
		en = "Blue",
		es = "Azul",
		de = "Blau",
		["zh-cn"] = "蓝色"
	},
}

return localizations
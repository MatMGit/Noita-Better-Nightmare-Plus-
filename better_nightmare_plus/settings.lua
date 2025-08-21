dofile("data/scripts/lib/mod_settings.lua")

NUMERIC_CHARACTERS = "0123456789"

local mod_id = "better_nightmare"
mod_settings_version = 1
mod_settings =
{
	{
		category_id = "enemy",
		ui_name = "ENEMY",
		ui_description = "Enemy tweaks",
		settings = {
			{
				id = "enemy_extra_hp_scale",
				ui_name = "Extra HP scale",
				ui_description = "Enemy extra HP scale multiplier.\n1 = nightmare\n0.5 = half nightmare\n0 = disabled",
				value_default = "1",
				allowed_characters = NUMERIC_CHARACTERS .. "-.",
				scope = MOD_SETTING_SCOPE_RUNTIME_RESTART
			},
			{
				id = "enemy_extra_attack_speed",
				ui_name = "Extra attack speed",
				ui_description = "Enemy extra attack speed multiplier.\n1 = nightmare\n0.5 = half nightmare\n0 = disabled",
				value_default = "1",
				allowed_characters = NUMERIC_CHARACTERS .. "-.",
				scope = MOD_SETTING_SCOPE_RUNTIME_RESTART
			},
			{
				id = "enemy_perk_chance",
				ui_name = "Perk chance",
				ui_description = "Chance of each enemy being given a perk.",
				value_default = 1 / 15,
				value_min = 0,
				value_max = 1,
				value_display_multiplier = 100,
				value_display_formatting = " $0 %",
				scope = MOD_SETTING_SCOPE_RUNTIME
			},
			{
				id = "enemy_wand_chance",
				ui_name = "Wand chance",
				ui_description = "Chance of each enemy being given a wand.",
				value_default = 1 / 20,
				value_min = 0,
				value_max = 1,
				value_display_multiplier = 100,
				value_display_formatting = " $0 %",
				scope = MOD_SETTING_SCOPE_RUNTIME
			}
		}
	},
	{
		category_id = "player",
		ui_name = "PLAYER",
		ui_description = "Player tweaks",
		settings = {
			{
				id = "player_diminished_resistance",
				ui_name = "Diminished resistance",
				ui_description = "Player diminished resistance multiplier.\n1 = nightmare\n0.5 = half nightmare\n0 = disabled",
				value_default = "1",
				allowed_characters = NUMERIC_CHARACTERS .. "-.",
				scope = MOD_SETTING_SCOPE_NEW_GAME
			}
		}
	},
	{
		category_id = "starting",
		ui_name = "START",
		ui_description = "Starting Conditions",
		settings = {
			{
				id = "nightmare_biome_map",
				ui_name = "Nightmare biome map",
				ui_description = "Does it load nightmare biome map?",
				value_default = true,
				scope = MOD_SETTING_SCOPE_NEW_GAME
			},
			{
				id = "nightmare_starting_perks",
				ui_name = "Nightmare starting perks",
				ui_description = "Does it spawn nightmare starting perks?",
				value_default = true,
				scope = MOD_SETTING_SCOPE_NEW_GAME
			},
			{
				id = "nightmare_starting_wands",
				ui_name = "Nightmare starting wands",
				ui_description = "Does it spawn nightmare starting wands?",
				value_default = true,
				scope = MOD_SETTING_SCOPE_NEW_GAME
			}
		}
	}
}

function ModSettingsUpdate(init_scope)
	local old_version = mod_settings_get_version(mod_id)
	mod_settings_update(mod_id, mod_settings, init_scope)
end

function ModSettingsGuiCount()
	return mod_settings_gui_count(mod_id, mod_settings)
end

function ModSettingsGui(gui, in_main_menu)
	mod_settings_gui(mod_id, mod_settings, gui, in_main_menu)
end

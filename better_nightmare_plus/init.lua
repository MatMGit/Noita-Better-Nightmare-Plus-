-- all functions below are optional and can be left out

--[[

function OnModPreInit()
	print("Mod - OnModPreInit()") -- First this is called for all mods
end

function OnModInit()
	print("Mod - OnModInit()") -- After that this is called for all mods
end

function OnModPostInit()
	print("Mod - OnModPostInit()") -- Then this is called for all mods
end



function OnWorldInitialized() -- This is called once the game world is initialized. Doesn't ensure any world chunks actually exist. Use OnPlayerSpawned to ensure the chunks around player have been loaded or created.
	GamePrint( "OnWorldInitialized() " .. tostring(GameGetFrameNum()) )
end

function OnWorldPreUpdate() -- This is called every time the game is about to start updating the world
	GamePrint( "Pre-update hook " .. tostring(GameGetFrameNum()) )
end

function OnWorldPostUpdate() -- This is called every time the game has finished updating the world
	GamePrint( "Post-update hook " .. tostring(GameGetFrameNum()) )
end

]]
--

--[[
nxml.parse_file(_biome_all.xml, read)
ModTextFileGetContent(_biome_all.xml)
biomes_list_searched = false
while (biomes_list_searched == true) {
string.find(biomes_list_searched, "biome_filename=")
}
]]
--

---lerp math
---@param from number|nil
---@param to number
---@param weight number|string|boolean|nil
---@return number
local function lerp(from, to, weight)
	from = tonumber(from) or 1
	to = tonumber(to) or 1
	weight = tonumber(weight) or 1
	return from + (to - from) * weight
end
---Sets Biome HP and Attack Speed
---@param biome_name string
---@param hp_scale number
---@param attack_speed number
local function set_biome_to_nightmare(biome_name, hp_scale, attack_speed)
	local biome_filename = "data/biome/" .. biome_name .. ".xml"

	local hp_biome = BiomeGetValue(biome_filename, "game_enemy_hp_scale")
	local hp_weight = ModSettingGet("better_nightmare.enemy_extra_hp_scale")
	hp_scale = lerp(hp_biome, hp_scale, hp_weight)

	local attack_speed_biome = BiomeGetValue(biome_filename, "game_enemy_attack_speed")
	local attack_speed_weight = ModSettingGet("better_nightmare.enemy_extra_attack")
	attack_speed = lerp(attack_speed_biome, attack_speed, attack_speed_weight)

	BiomeSetValue(biome_filename, "game_enemy_hp_scale", hp_scale) -- game_enemy_hp_scale 1.f = default
	BiomeSetValue(biome_filename, "game_enemy_attack_speed", attack_speed) -- game_enemy_attack_speed 1.f = default
end

-- This is called once the game world is initialized. Doesn't ensure any world chunks actually exist. Use OnPlayerSpawned to ensure the chunks around player have been loaded or created.
function OnWorldInitialized()
	-- GamePrint( "OnWorldInitialized() " .. tostring(GameGetFrameNum()) )
	-- const char* lua_func_name = "LoadPixelScene( string materials_filename, string colors_filename, x, y, string background_file, skip_biome_checks = false, skip_edge_textures = false, color_to_material_table = {} )";

	-- biome data is not saved, so we do these every time

	set_biome_to_nightmare("clouds", 15, 2)
	set_biome_to_nightmare("coalmine", 3, 2)
	set_biome_to_nightmare("coalmine_alt", 3, 2)
	set_biome_to_nightmare("crypt", 15, 3.33)
	set_biome_to_nightmare("desert", 15, 2)
	set_biome_to_nightmare("excavationsite", 2, 2)
	set_biome_to_nightmare("forest", 15, 2)
	set_biome_to_nightmare("fungicave", 7, 2)
	set_biome_to_nightmare("pyramid", 7, 2.5)
	set_biome_to_nightmare("rainforest", 9, 2)
	set_biome_to_nightmare("rainforest_open", 9, 2)
	set_biome_to_nightmare("sandcave", 10, 0.4)
	set_biome_to_nightmare("snowcastle", 3.5, 2)
	set_biome_to_nightmare("snowcave", 2, 2)
	set_biome_to_nightmare("snowcave_tunnel", 7.5, 2)
	set_biome_to_nightmare("the_end", 50, 10)
	set_biome_to_nightmare("the_sky", 50, 10)
	set_biome_to_nightmare("vault", 12.5, 2)
	set_biome_to_nightmare("vault_frozen", 16, 4)
	set_biome_to_nightmare("wandcave", 16, 2)

	local key = "NIGHTMARE_MOD_TRYING_TO_LOAD_PIXELS_SCENES_ONLY_ONCE"
	local is_initialized = GlobalsGetValue(key)
	if is_initialized == "yes" then
		return
	end
	GlobalsSetValue(key, "yes")

	if ModSettingGet("better_nightmare.nightmare_biome_map") then
		LoadPixelScene("data/biome_impl/clean_entrance.png", "", 128, 1535, "", true, true)
		LoadPixelScene("data/biome_impl/clean_entrance.png", "", 128, 4095, "", true, true)
		LoadPixelScene("data/biome_impl/clean_entrance.png", "", 128, 6655, "", true, true)
		LoadPixelScene("data/biome_impl/clean_entrance.png", "", 128, 10751, "", true, true)
	end

	GameAddFlagRun("run_nightmare")
end

function OnPlayerSpawned(player_entity)
	local key = "NIGHTMARE_MOD_TRYING_TO_MODIFY_PLAYER_DATA_ONLY_ONCE"
	local is_initialized = GlobalsGetValue(key)
	if is_initialized == "yes" then
		return
	end
	GlobalsSetValue(key, "yes")

	local damagemodels = EntityGetComponent(player_entity, "DamageModelComponent")
	if damagemodels ~= nil then
		for i, damagemodel in ipairs(damagemodels) do
			local melee = tonumber(ComponentObjectGetValue(damagemodel, "damage_multipliers", "melee"))
			local projectile = tonumber(ComponentObjectGetValue(damagemodel, "damage_multipliers", "projectile"))
			local explosion = tonumber(ComponentObjectGetValue(damagemodel, "damage_multipliers", "explosion"))
			local electricity = tonumber(ComponentObjectGetValue(damagemodel, "damage_multipliers", "electricity"))
			local fire = tonumber(ComponentObjectGetValue(damagemodel, "damage_multipliers", "fire"))
			local drill = tonumber(ComponentObjectGetValue(damagemodel, "damage_multipliers", "drill"))
			local slice = tonumber(ComponentObjectGetValue(damagemodel, "damage_multipliers", "slice"))
			local ice = tonumber(ComponentObjectGetValue(damagemodel, "damage_multipliers", "ice"))
			local healing = tonumber(ComponentObjectGetValue(damagemodel, "damage_multipliers", "healing"))
			local physics_hit = tonumber(ComponentObjectGetValue(damagemodel, "damage_multipliers", "physics_hit"))
			local radioactive = tonumber(ComponentObjectGetValue(damagemodel, "damage_multipliers", "radioactive"))
			local poison = tonumber(ComponentObjectGetValue(damagemodel, "damage_multipliers", "poison"))

			melee = melee * 3
			projectile = projectile * 2
			explosion = explosion * 2
			electricity = electricity * 2
			fire = fire * 2
			drill = drill * 2
			slice = slice * 2
			ice = ice * 2
			radioactive = radioactive * 2
			poison = poison * 3
			melee = lerp(
				ComponentObjectGetValue2(damagemodel, "damage_multipliers", "melee"),
				melee,
				tonumber(ModSettingGet("better_nightmare.player_diminished_resistance"))
			)
			projectile = lerp(
				ComponentObjectGetValue2(damagemodel, "damage_multipliers", "projectile"),
				projectile,
				tonumber(ModSettingGet("better_nightmare.player_diminished_resistance"))
			)
			explosion = lerp(
				ComponentObjectGetValue2(damagemodel, "damage_multipliers", "explosion"),
				explosion,
				tonumber(ModSettingGet("better_nightmare.player_diminished_resistance"))
			)
			electricity = lerp(
				ComponentObjectGetValue2(damagemodel, "damage_multipliers", "electricity"),
				electricity,
				tonumber(ModSettingGet("better_nightmare.player_diminished_resistance"))
			)
			fire = lerp(
				ComponentObjectGetValue2(damagemodel, "damage_multipliers", "fire"),
				fire,
				tonumber(ModSettingGet("better_nightmare.player_diminished_resistance"))
			)
			drill = lerp(
				ComponentObjectGetValue2(damagemodel, "damage_multipliers", "drill"),
				drill,
				tonumber(ModSettingGet("better_nightmare.player_diminished_resistance"))
			)
			slice = lerp(
				ComponentObjectGetValue2(damagemodel, "damage_multipliers", "slice"),
				slice,
				tonumber(ModSettingGet("better_nightmare.player_diminished_resistance"))
			)
			ice = lerp(
				ComponentObjectGetValue2(damagemodel, "damage_multipliers", "ice"),
				ice,
				tonumber(ModSettingGet("better_nightmare.player_diminished_resistance"))
			)
			radioactive = lerp(
				ComponentObjectGetValue2(damagemodel, "damage_multipliers", "radioactive"),
				radioactive,
				tonumber(ModSettingGet("better_nightmare.player_diminished_resistance"))
			)
			poison = lerp(
				ComponentObjectGetValue2(damagemodel, "damage_multipliers", "poison"),
				poison,
				tonumber(ModSettingGet("better_nightmare.player_diminished_resistance"))
			)

			ComponentObjectSetValue(damagemodel, "damage_multipliers", "melee", tostring(melee))
			ComponentObjectSetValue(damagemodel, "damage_multipliers", "projectile", tostring(projectile))
			ComponentObjectSetValue(damagemodel, "damage_multipliers", "explosion", tostring(explosion))
			ComponentObjectSetValue(damagemodel, "damage_multipliers", "electricity", tostring(electricity))
			ComponentObjectSetValue(damagemodel, "damage_multipliers", "fire", tostring(fire))
			ComponentObjectSetValue(damagemodel, "damage_multipliers", "drill", tostring(drill))
			ComponentObjectSetValue(damagemodel, "damage_multipliers", "slice", tostring(slice))
			ComponentObjectSetValue(damagemodel, "damage_multipliers", "ice", tostring(ice))
			ComponentObjectSetValue(damagemodel, "damage_multipliers", "healing", tostring(healing))
			ComponentObjectSetValue(damagemodel, "damage_multipliers", "physics_hit", tostring(physics_hit))
			ComponentObjectSetValue(damagemodel, "damage_multipliers", "radioactive", tostring(radioactive))
			ComponentObjectSetValue(damagemodel, "damage_multipliers", "poison", tostring(poison))
		end
	end

	-- GamePrint( "OnPlayerSpawned() - done" )
end

-- This code runs when all mods' filesystems are registered

-- Will override some magic numbers using the specified file
ModMagicNumbersFileAdd("mods/better_nightmare/files/magic_numbers.xml")
if ModSettingGet("better_nightmare.nightmare_biome_map") then
	ModTextFileSetContent(
		"data/biome/_pixel_scenes.xml",
		ModTextFileGetContent("mods/better_nightmare/files/_pixel_scenes.xml")
	)
else
	ModTextFileSetContent(
		"mods/better_nightmare/files/magic_numbers.xml",
		ModTextFileGetContent("mods/better_nightmare/files/magic_numbers.xml"):gsub(
			'BIOME_MAP="mods/better_nightmare/files/biome_map.lua"',
			""
		)
	)
end

ModLuaFileAppend("data/scripts/perks/perk_list.lua", "mods/better_nightmare/files/perk_list_appends.lua")
ModLuaFileAppend("data/scripts/items/potion.lua", "mods/better_nightmare/files/potion_appends.lua")
ModLuaFileAppend("data/scripts/director_helpers.lua", "mods/better_nightmare/files/director_helpers_appends.lua")

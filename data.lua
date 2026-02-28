--- @class BitersSpawnOnResources.ModData
--- @field surface string
--- @field density float
--- @field allow_replacements {[string]: boolean}
--- @field entities BitersSpawnOnResources.EnemyData[]
---
--- Size of random adjustment applied to distance calculations in chunks
--- @field distance_fuzz float

--- @class BitersSpawnOnResources.EnemyData
--- @field name string
--- @field chance float
--- @field clear_bb_size float
---
--- Hard minimum distance in chunks to spawn the entity
--- @field min_distance? float
---
--- Hard maximium distance in chunks to spawn the entity
--- @field max_distance? float

---@type BitersSpawnOnResources.ModData
local nauvis_data = {
	surface = "nauvis",
	density = 0.1,
	distance_fuzz = 32,
	allow_replacements = {
		["tree"] = true,
		["plant"] = true,
		["simple-entity"] = true,
		["cliff"] = true,
	},
	entities = {
		{
			name = "biter-spawner",
			chance = 1,
			clear_bb_size = 3,
			min_distance = 32,
		},
		{
			name = "spitter-spawner",
			chance = 1,
			clear_bb_size = 3,
			min_distance = 32,
		},
		{
			name = "behemoth-worm-turret",
			chance = 0.5,
			clear_bb_size = 1.5,
			min_distance = 2500,
		},
		{
			name = "big-worm-turret",
			chance = 0.5,
			clear_bb_size = 1.5,
			min_distance = 1500,
			max_distance = 2500,
		},
		{
			name = "medium-worm-turret",
			chance = 0.5,
			clear_bb_size = 1.5,
			min_distance = 450,
			max_distance = 1500,
		},
		{
			name = "small-worm-turret",
			chance = 0.5,
			clear_bb_size = 1,
			max_distance = 450,
		},
	},
}

data:extend({
	{
		type = "mod-data",
		name = "biters-nest-on-resources-nauvis",
		data_type = "biters-nest-on-resources",
		data = nauvis_data,
	},
})

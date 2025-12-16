extends Node2D

const TerrainType = preload("res://global.gd").TerrainType

func _ready() -> void:
	var noise_gen = FastNoiseLite.new();
	var terrain_grid = $Terrain_tilemaplayer
	noise_gen.seed = 10;
	noise_gen.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	var grid_size = Global.GRID_SIZE;
	for x in range(0,grid_size.x):
		for y in range(0,grid_size.y):
			var terrain_value = noise_gen.get_noise_2d(x,y);
			if terrain_value > 0:
				terrain_grid.set_terrain_tile(x,y,TerrainType.GROUND)
			else:
				terrain_grid.set_terrain_tile(x,y,TerrainType.WATER)

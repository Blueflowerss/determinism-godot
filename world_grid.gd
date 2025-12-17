extends Node2D
class_name WorldGrid
const ActorObject = preload("res://actor.tscn")
const TerrainType = preload("res://global.gd").TerrainType
@export var update_time : int = 10
var update_timer : int = 1
func _ready() -> void:
	var noise_gen = FastNoiseLite.new();
	var terrain_grid = $Terrain_tilemaplayer
	noise_gen.seed = 10;
	noise_gen.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	var grid_size = Global.GRID_SIZE;
	for i in range(0,10):
		var actor_instance : Actor = ActorObject.instantiate()
		actor_instance.cell_position = Vector2i(0,i)
		add_child(actor_instance)
	for x in range(0,grid_size.x):
		for y in range(0,grid_size.y):
			var terrain_value = noise_gen.get_noise_2d(x,y);
			if terrain_value > 0:
				terrain_grid.set_terrain_tile(x,y,TerrainType.GROUND)
			else:
				terrain_grid.set_terrain_tile(x,y,TerrainType.WATER)
func _process(delta: float) -> void:
	if update_timer <= 0:
		update_timer = update_time
		get_tree().call_group("actors","update");
	else:
		update_timer -= delta	
func get_position_on_grid(cell_position: Vector2i) -> Vector2:
	return $Terrain_tilemaplayer.map_to_local(cell_position)

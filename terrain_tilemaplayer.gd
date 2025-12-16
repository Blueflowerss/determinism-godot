extends TileMapLayer

const TerrainType = preload("res://global.gd").TerrainType

func set_terrain_tile(pos_x: int, pos_y: int,Terrain_id: Variant):
	set_cell(Vector2i(pos_x,pos_y),1,TerrainDictionary[Terrain_id])

var TerrainDictionary = {
	TerrainType.GROUND: Vector2i(1,0),
	TerrainType.WATER: Vector2i(3,0)
}

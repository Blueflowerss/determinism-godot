extends Node2D
class_name Actor

static var ActivityType = {
	THINK = 0,
	TRAVEL = 1,
	ATTACK = 2,
};
static var EntityType = {
	GOD = 0,
	PERSON = 1,
	CREATURE = 2,
};
var cell_position : Vector2i = Vector2i(0,0)
var current_activity : int = ActivityType.THINK;
var entity_type : int = EntityType.PERSON;
var parent : WorldGrid;
func _ready() -> void:
	parent = get_parent()
func update():
	position = parent.get_position_on_grid(cell_position)

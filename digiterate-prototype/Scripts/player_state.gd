extends Node
#class_name PlayerState


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	

var gold: int = 10
var max_units: int = 5
var current_units: int = 0

func can_play_unit(unit_data: UnitData) -> bool:
	# Replace with your actual game rules (e.g., cost check, board space)
	return gold >= unit_data.cost and current_units < max_units

func play_unit(unit_data: UnitData) -> void:
	gold -= unit_data.cost
	current_units += 1

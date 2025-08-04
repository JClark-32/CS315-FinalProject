extends Node

@onready var paint_14 = load("res://legend/paint/14.tres")
const Car = preload("res://legend/legend.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var _ai = get_tree().get_nodes_in_group("ai")
	print(_ai.size())
	for _car in _ai:
		if _car.car_type == 0:
			print(_car.paint)
			_car.paint = paint_14
			print(_car.paint)

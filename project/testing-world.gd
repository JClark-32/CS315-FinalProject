extends Node3D

var _time_start := 0.0
var _time_now := 0.0
var _lap_count = 0
var _time_elapsed := 0.0
var _path_speed = 0


func _ready() -> void:
	_time_start = Time.get_unix_time_from_system()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	_time_now = Time.get_unix_time_from_system()
	_time_elapsed = _time_now - _time_start
	
	_path_speed += 5 * _delta
	_path_speed = clamp(_path_speed, 0, 35)
	$Path3D/PathFollow3D.progress+=_path_speed*_delta


func _on_area_3d_body_shape_entered(_body_rid: RID, body: Node3D, _body_shape_index: int, _local_shape_index: int) -> void:
	print(body.name)
	if body == $PlayerLegend:
		_time_start = Time.get_unix_time_from_system()
		_lap_count += 1


func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://menus/main_menu.tscn")

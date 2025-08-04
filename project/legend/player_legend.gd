extends "res://legend/legend_base.gd"


func get_input():
	speed_input = Input.get_axis("go_back", "go_forward") * acceleration
	turn_input = Input.get_axis("go_right", "go_left") * deg_to_rad(steering)

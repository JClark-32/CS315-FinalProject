extends Control


func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://track-fairgrounds/fairgrounds.tscn")


func _on_credits_button_pressed() -> void:
	get_tree().change_scene_to_file("res://menus/credits.tscn")

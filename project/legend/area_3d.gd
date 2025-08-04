extends Area3D

signal check(area)
signal finish


func _on_area_entered(area: Area3D) -> void:
	if area.is_in_group("check"):
		#print("test")
		check.emit(area)
	elif area.is_in_group("finish"):
		check.emit(area)
		finish.emit()

extends AudioStreamPlayer


var music = preload("res://menus/burn_the_world_waltz.mp3")


func _ready() -> void:
	self.stream = music
	self.play()
	self.volume_db = -10

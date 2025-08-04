extends Node3D

var _time_start := 0.0
var _time_now := 0.0
var _lap_count = 0
var _time_elapsed := 0.0
var _last_checkpoint := false;
var _old_highest_value := 0
var _order_dict = {}
var _highest_lap = []

func _ready() -> void:
	$CongratsLabel.visible=false
	_time_start = Time.get_unix_time_from_system()
	var _ai_list = get_tree().get_nodes_in_group("ai")
	_order_dict["PlayerLegend"]=0
	for _ai in _ai_list:
		_order_dict[_ai.name] = 0

func _process(_delta: float) -> void:
	_time_now = Time.get_unix_time_from_system()
	_time_elapsed = _time_now - _time_start


func _on_start_body_entered(body: Node3D) -> void:
	if(body.name != "StaticBody3D"):
		if body.is_in_group("ai") or body.name == "PlayerLegend":
			_order_dict[body.name]+=1
	
	if _order_dict.values().max() > _old_highest_value:
		_highest_lap.clear()
		_old_highest_value = _order_dict.values().max()
		
	if(body.name != "StaticBody3D"):
		if _order_dict[body.name] == _order_dict.values().max():
			_highest_lap.append(body.name)
	
	print(_highest_lap)
	
	if(_highest_lap.find("PlayerLegend")>=0):
		$UI/Position/Position.text = str(_highest_lap.find("PlayerLegend")+1)
	
	if _lap_count == 11:
		$CongratsLabel.visible=true
		if (_highest_lap.find("PlayerLegend")!=0):
			$CongratsLabel.text = str("You got P" + $UI/Position/Position.text + " Try Again!!!")
		else:
			$CongratsLabel.text = "YOU WON CONGRATULATIONS!!!!!!!"
		$UI/BackButton.position=$ButtonPosition.position
	
	if body == $PlayerLegend and _last_checkpoint:
		$"UI/InstructionLabel".visible=false
		_last_checkpoint=false
		$UI/AudioStreamPlayer.play()
		_time_start = Time.get_unix_time_from_system()
		_lap_count += 1
		$"UI/LapCount/Lap Count".text = str(_lap_count)
		if(_lap_count>1):
			$UI/TimesLabel.text = str($UI/TimesLabel.text, "\n " , _lap_count-1, ": ", "%.3f" % _time_elapsed)
			_time_start = Time.get_unix_time_from_system()


func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://menus/main_menu.tscn")


func _on_checkpoint_6_body_entered(body: Node3D) -> void:
	if body == $PlayerLegend:
		_last_checkpoint=true

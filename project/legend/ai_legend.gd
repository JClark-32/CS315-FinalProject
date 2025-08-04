extends "res://legend/legend_base.gd"

@export var target_variance = .1
@onready var target = $"../PlayerLegend"
@onready var legend_checkpoint_collision = $MeshBase/Area3D
@export var paint = load("res://legend/paint/14.tres")
@export var car_type = 0

var acceleration_value = 0.0
var steering_value = 0.0
var total_checked = 0
var checked = 0
var rng = RandomNumberGenerator.new()
var waypoints = []  # List to store the waypoints
var current_waypoint = 0  # Index of the current waypoint


func _ready() -> void:
	if(rng.randi_range(0,1)==1):
		$MeshBase/LegendBaseAlt.visible=true
		$MeshBase/LegendBase.visible=false
		car_type=1
	else:
		$MeshBase/LegendBase.visible=true
		$MeshBase/LegendBaseAlt.visible=false
		car_type=0
	
	if car_type == 0:
		$MeshBase/LegendBase.material_override = paint
	self.acceleration = rng.randf_range(31, 36)
	waypoints = get_tree().get_nodes_in_group("check")
	legend_checkpoint_collision.check.connect(_on_checkpoint_body_entered.bind())


func get_input():
	var target_direction = (waypoints[current_waypoint].global_transform.origin - car_mesh.global_transform.origin).normalized()
	
	var cross = car_mesh.global_transform.basis[2].cross(target_direction)
	
	if cross.y > 0.1:
		steering_value = -1  # Turn right
	elif cross.y < -0.1:
		steering_value = 1  # Turn left
	else:
		steering_value = 0

	steering_value = clamp(steering_value,-1.25,1.25)
	var distance_to_waypoint = (car_mesh.global_transform.origin - waypoints[current_waypoint].global_transform.origin).length()

	if distance_to_waypoint > 15:
		acceleration_value = 1
	elif distance_to_waypoint > 10:
		acceleration_value = 0.9
	else:
		acceleration_value = 0.75
	
	speed_input = acceleration_value * acceleration
	turn_input = steering_value * deg_to_rad(steering)
	

func _on_checkpoint_body_entered(area: Area3D) -> void:
	if area.is_in_group("finish") and checked == waypoints.size():
		checked = 0
	
	if area.is_in_group("check"):
		if area.checkpoint_number == current_waypoint:
			checked += 1
			total_checked += 1
			set_next_target()


func set_next_target():
	# update next checkpoint
	if current_waypoint == waypoints.size() - 1:
		current_waypoint = 0
	else:
		current_waypoint +=1
		
	randomize_ai_target()


func randomize_ai_target():
	waypoints[current_waypoint].global_transform.origin += Vector3(rng.randf_range(-target_variance, target_variance), 0 , rng.randf_range(-target_variance, target_variance))

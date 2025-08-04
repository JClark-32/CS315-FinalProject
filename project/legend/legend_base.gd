extends RigidBody3D

var sphere_offset = Vector3(0,-0.65,0)
var acceleration = 32.0
var steering = 19.0
var turn_speed = 4.0
var turn_stop_limit = 0.75
var body_tilt = 100
var speed_input = 0
var turn_input = 0

@onready var audio_stream_player := $MeshBase/AudioStreamPlayer3D
@onready var back_wheel_collision = $CarBall
@onready var car_mesh = $MeshBase
@onready var body_mesh = $MeshBase/LegendBase
@onready var ground_ray = $MeshBase/RayCast3D
@onready var right_wheel = $MeshBase/WheelRF
@onready var left_wheel = $MeshBase/WheelLF
#@onready var camera_pivot = $MeshBase/CameraPivot
#@onready var camera_3d = $MeshBase/CameraPivot/Camera3D

func _ready() -> void:
	audio_stream_player.play()


func _physics_process(_delta):
	car_mesh.position = position + sphere_offset
	if ground_ray.is_colliding():
		apply_central_force(-car_mesh.global_transform.basis.z * speed_input)
	
	#camera_pivot.global_position = camera_pivot.global_position.lerp(global_position, delta * 20.0)
	#camera_pivot.transform = camera_pivot.transform.interpolate_with(transform, delta * 20)


func _process(delta):
	if speed_input > 0:
		audio_stream_player.pitch_scale+=speed_input*delta/5
	else:
		audio_stream_player.pitch_scale=1
	audio_stream_player.pitch_scale=clamp(audio_stream_player.pitch_scale, 1, 2)
	
	if not ground_ray.is_colliding():
		return
	get_input()
	
	var wheel_rotation = deg_to_rad(90)
	
	back_wheel_collision.rotation.y = car_mesh.rotation.y
	right_wheel.rotation.y = -wheel_rotation + turn_input 
	left_wheel.rotation.y = wheel_rotation + turn_input

	
	if linear_velocity.length() > turn_stop_limit:
		var new_basis = car_mesh.global_transform.basis.rotated(car_mesh.global_transform.basis.y, turn_input)
		car_mesh.global_transform.basis = car_mesh.global_transform.basis.slerp(new_basis, turn_speed * delta)
		car_mesh.global_transform = car_mesh.global_transform.orthonormalized()
		var t = turn_input * linear_velocity.length() / body_tilt
		body_mesh.rotation.x = lerp(body_mesh.rotation.x, t, 5.0 * delta)
		if ground_ray.is_colliding():
			var n = ground_ray.get_collision_normal()
			var xform = align_with_y(car_mesh.global_transform, n)
			car_mesh.global_transform = car_mesh.global_transform.interpolate_with(xform, 10.0 * delta)


func align_with_y(xform, new_y):
	xform.basis.y = new_y
	xform.basis.x = -xform.basis.z.cross(new_y)
#	xform.basis = xform.basis.orthonormalized()
	return xform.orthonormalized()


func get_input():
	pass

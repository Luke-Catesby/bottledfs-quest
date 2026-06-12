extends RigidBody3D

@onready var ray_cast_up: RayCast3D = $RayCastUp
@onready var ray_cast_down: RayCast3D = $RayCastDown

@onready var label: Label = $"../../../Label"



const SPEED = 1.5
const JUMP_VELOCITY = 8
var depth = 0
var time = 0.0

func _integrate_forces(state: PhysicsDirectBodyState3D) -> void:
	
	var gravity = state.total_gravity.y
	time += state.step

#calculate boyancy
	if ray_cast_up.is_colliding():
		var water_surface_y = ray_cast_up.get_collision_point().y
		depth = global_position.y - water_surface_y
	if ray_cast_down.is_colliding():
		var water_surface_y = ray_cast_down.get_collision_point().y
		depth = global_position.y - water_surface_y
	
	
	
	
# get movement vector
	var input = Input.get_vector("left", "right", "up", "down")
	
# get camera basis
	var cam_basis = get_viewport().get_camera_3d().global_transform.basis
	var forward = -cam_basis.z
	var right = cam_basis.x
	
# Flatten to XZ so the character doesn't move on Y
	forward.y = 0
	right.y = 0
	forward = forward.normalized()
	right = right.normalized()
	
# Calculates direction in relation to where camera is looking
	var direction = (right * input.x + forward * -input.y)
	
	
#apply boyancy 
	if abs(depth) < 0.2:
		gravity_scale = 0
		direction.y = sin(time * 3) * 0.1 + (depth * -20)
	elif depth < 0:
		gravity_scale = 0
		direction.y = (depth * - 10)
		

	else:
		gravity_scale = 1
		
	
#jump
	if Input.is_action_pressed("jump"):
		direction.y = JUMP_VELOCITY
		

	label.text = str(depth)
	apply_central_force(direction * SPEED)
		

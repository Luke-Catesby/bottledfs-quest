extends Camera3D

@onready var bottle: RigidBody3D = $"../Bottle"





const camera_lag = 3
const camera_offset = Vector3(10,10,-10)



func _process(delta: float) -> void:

	#camera_position = camera_position.lerp(bottle.global_position, delta * camera_lag)
	self.global_position = self.global_position.lerp(bottle.global_position + camera_offset, delta * camera_lag)
	look_at(self.global_position - camera_offset)

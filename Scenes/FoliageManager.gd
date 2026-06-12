extends StaticBody3D

const GRASS_COUNT = 30000
const GRASS_SCALE = 0.3


func _ready() -> void:
	
	seed(1)
	var grass01 = preload("res://Scenes/Grass.tscn")
	var space = get_world_3d().direct_space_state
	
	
	for i in GRASS_COUNT:
		var x = randf_range(-5.0, 5.0)
		var z = randf_range(-5.0, 5.0)

		var ray = PhysicsRayQueryParameters3D.create(
			Vector3(x, 100,z),
			Vector3(x, -100, z)
		)
		var result = space.intersect_ray(ray)
		if result and result.collider.get_parent().name.to_lower().contains("grass"):
			var grass_type = randi_range(1,2)
			if grass_type == 1:
				var grass = grass01.instantiate() 
			else:
				var grass = grass01.instantiate() 
			
				var random_scale = randf_range(1, 1) * GRASS_SCALE
				grass.scale = Vector3(random_scale,random_scale,random_scale)
				grass.position = result.position
				add_child(grass)
	

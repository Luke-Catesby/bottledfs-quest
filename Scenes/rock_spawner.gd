extends Node3D

var rocks = [
	preload("res://Assets/Rocks/Rock_01-col.glb") as PackedScene,
	preload("res://Assets/Rocks/Rock_02-col.glb") as PackedScene,
	preload("res://Assets/Rocks/Rock_03-col.glb") as PackedScene,
	preload("res://Assets/Rocks/Rock_04-col.glb") as PackedScene,
	preload("res://Assets/Rocks/Rock_05-col.glb") as PackedScene,
	preload("res://Assets/Rocks/Rock_06-col.glb") as PackedScene,
	preload("res://Assets/Rocks/Rock_07-col.glb") as PackedScene,
	preload("res://Assets/Rocks/Rock_08-col.glb") as PackedScene,
	preload("res://Assets/Rocks/Rock_09-col.glb") as PackedScene,
	preload("res://Assets/Rocks/Rock_10-col.glb") as PackedScene,
	preload("res://Assets/Rocks/Rock_11-col.glb") as PackedScene,
	preload("res://Assets/Rocks/Rock_12-col.glb") as PackedScene,
	preload("res://Assets/Rocks/Rock_13-col.glb") as PackedScene,
	preload("res://Assets/Rocks/Rock_14-col.glb") as PackedScene,
	preload("res://Assets/Rocks/Rock_15-col.glb") as PackedScene,
	preload("res://Assets/Rocks/Rock_16-col.glb") as PackedScene,
	preload("res://Assets/Rocks/Rock_17-col.glb") as PackedScene,
	preload("res://Assets/Rocks/Rock_18-col.glb") as PackedScene,
	preload("res://Assets/Rocks/Rock_19-col.glb") as PackedScene,
	preload("res://Assets/Rocks/Rock_20-col.glb") as PackedScene,
]

func _ready() -> void:

	var spawn_points = get_tree().get_root().find_children("rock_spawn_point*", "MeshInstance3D", true, false)

	for point in spawn_points:
		point.visible = false

		var rock_scene = rocks[randi() % rocks.size()]
		var rock = rock_scene.instantiate()
		rock.global_position = point.global_position
		rock.rotation.y = randf_range(0, 360)
		add_child(rock)

		
		

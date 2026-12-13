extends Node3D

@export var target_scene: PackedScene
@export var target_count = 10

var time_elapsed = 0.0
var is_running = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_targets()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()
	if is_running:
		time_elapsed += delta
		$"../CanvasLayer/Timer".text = "Time: %.2f" % time_elapsed
		
		if get_tree().get_nodes_in_group("target").size() == 0:
			is_running = false
			$"../CanvasLayer/CenterContainer/Congrats".text = "Finished in %.2f seconds! Press R to Restart" % time_elapsed
			$"../CanvasLayer/CenterContainer/Congrats".visible = true



func spawn_targets():
	for i in range(target_count):
		var target = target_scene.instantiate()
		add_child(target)
		
		var random_x = randf_range(-7.0, 7.0)
		var random_z = randf_range(-7.0, 7.0)
		
		target.position = Vector3(random_x, 0, random_z)

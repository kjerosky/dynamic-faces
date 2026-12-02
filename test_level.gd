class_name TestLevel
extends Node3D

@onready var mouth: MeshInstance3D = %Mouth

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("debug-quit"):
		get_tree().quit()
	
	var mouth_mesh_material = mouth.get_active_material(0) as ShaderMaterial
	if Input.is_action_just_pressed("use-mouth-1"):
		mouth_mesh_material.set_shader_parameter("MouthSelection", 0)
	elif Input.is_action_just_pressed("use-mouth-2"):
		mouth_mesh_material.set_shader_parameter("MouthSelection", 1)
	elif Input.is_action_just_pressed("use-mouth-3"):
		mouth_mesh_material.set_shader_parameter("MouthSelection", 2)
	elif Input.is_action_just_pressed("use-mouth-4"):
		mouth_mesh_material.set_shader_parameter("MouthSelection", 3)

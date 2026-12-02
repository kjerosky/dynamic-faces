class_name TestLevel
extends Node3D

@onready var face: MeshInstance3D = %Face

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("debug-quit"):
		get_tree().quit()
	
	var face_material = face.get_active_material(0) as ShaderMaterial
	if Input.is_action_just_pressed("use-mouth-1"):
		face_material.set_shader_parameter("MouthSelection", 0)
	elif Input.is_action_just_pressed("use-mouth-2"):
		face_material.set_shader_parameter("MouthSelection", 1)
	elif Input.is_action_just_pressed("use-mouth-3"):
		face_material.set_shader_parameter("MouthSelection", 2)
	elif Input.is_action_just_pressed("use-mouth-4"):
		face_material.set_shader_parameter("MouthSelection", 3)

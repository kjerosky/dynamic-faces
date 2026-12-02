class_name TestLevel
extends Node3D

@onready var face: MeshInstance3D = %Face
@onready var test_sentence: AudioStreamPlayer = $TestSentence

const VISEME_NAME_TO_FACE_INDEX := {
	"X": 0,
	"A": 1,
	"B": 2,
	"C": 3,
	"D": 4,
	"E": 5,
	"F": 6,
}

var is_playing_sentence := false
var sentence_elapsed_time := 0.0

var sentence_visemes: Array = []

func _ready() -> void:
	var visemes_file := FileAccess.open("test-sentence-visemes.txt",FileAccess.READ)
	while !visemes_file.eof_reached():
		var line := visemes_file.get_line()
		var line_tokens := line.split("\t")
		if line_tokens.size() != 2:
			continue
		
		sentence_visemes.push_back({
			"time": float(line_tokens[0]),
			"viseme_index": VISEME_NAME_TO_FACE_INDEX[line_tokens[1]]
		})

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("debug-quit"):
		get_tree().quit()
	
	if !is_playing_sentence and Input.is_action_just_pressed("play-sentence"):
		is_playing_sentence = true
		sentence_elapsed_time = 0.0
		
		test_sentence.play()
	elif is_playing_sentence:
		if test_sentence.playing:
			sentence_elapsed_time += delta
		else:
			is_playing_sentence = false
	
	var face_selection := 0
	if is_playing_sentence:
		for entry in sentence_visemes:
			if sentence_elapsed_time >= entry.time:
				face_selection = entry.viseme_index
			else:
				break
	
	var face_material = face.get_active_material(0) as ShaderMaterial
	face_material.set_shader_parameter("FaceSelection", face_selection)

extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass 


func to_counter():
	get_tree().change_scene_to_file("res://counter.tscn")

func on_button_pressed() -> void:
	to_counter()

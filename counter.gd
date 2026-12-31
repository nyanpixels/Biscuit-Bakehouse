extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass 
	

func _to_kitchen():
	get_tree().change_scene_to_file("res://kitchen.tscn")

func _on_button_pressed() -> void:
	_to_kitchen()

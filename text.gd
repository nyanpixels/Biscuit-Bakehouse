extends Label

# initializes the variable. works same as putting in _ready() function, just for organization
@onready var label = "MarginContainer/Panel/MarginContainer/HBoxContainer/Label"

func type(order):
	pass

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.customer == false:
		type(Global.random_recipe)


func hide_text():
	label.text = ""



func _on_ready() -> void:
	pass # Replace with function body.

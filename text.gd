extends Label

func type():
	text = "Hello, can I have %s?"% Global.random_recipe

### When entering scene
func _ready() -> void:
	pass

### When textbox appears, start typing the order
func _on_textbox_start_order() -> void:
	type()

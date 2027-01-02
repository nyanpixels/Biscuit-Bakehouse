extends MarginContainer

signal start_order


func hide_textbox() -> void:
	visible = false

func show_textbox() -> void:
	visible = true

### When entering scene
func _ready() -> void:
	hide_textbox()

### When cat clicked
func _on_customer_talk() -> void:
	show_textbox()
	start_order.emit()

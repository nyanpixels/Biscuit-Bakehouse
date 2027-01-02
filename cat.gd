extends Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not Global.customer:
		position.x = 550
		position.y = 1500
		var tween = create_tween()
		tween.tween_property(self, "position:y", 650, 0.35)
		tween.tween_property(self, "position:y", 670, 0.15)
		Global.customer = true
	else:
		pass

signal customer_talk

func _on_hitbox_click(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		print("Hi!")
		customer_talk.emit()

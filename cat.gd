extends Sprite2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position.x = 550
	position.y = 1500
	
	var tween = create_tween()
	tween.tween_property(self, "position:y", 650, 0.4)
	tween.tween_property(self, "position:y", 670, 0.2)

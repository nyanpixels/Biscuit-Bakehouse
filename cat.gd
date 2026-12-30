extends Sprite2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position.x = 550
	position.y = 1500
	
	var tween = create_tween()
	tween.tween_property(self, "position:y", 650, 0.3)
	tween.tween_property(self, "position:y", 670, 0.1)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

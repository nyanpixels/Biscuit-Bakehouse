extends Camera2D

@export var camera_min_x : int = 0
@export var camera_max_x : int = 1080

const CAMERA_SCROLL_MARGIN = 300

func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# camera scrolling
	var mouse_position = get_viewport().get_mouse_position()

	if (mouse_position.x <= CAMERA_SCROLL_MARGIN):
		self.position.x -= 1500 * delta
	elif (mouse_position.x >= 1920 - CAMERA_SCROLL_MARGIN):
		self.position.x += 1500 * delta
		
	# restrict movement
	self.position.x = clamp(self.position.x, camera_min_x, camera_max_x)
	

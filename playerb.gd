extends StaticBody2D

var window_heigth: int
var player_heigth: int

var player_speed: int = 500

# Called when the node enters the scene tree for the first time.
func _ready():
	window_heigth = get_viewport_rect().size.y
	player_heigth = $ColorRect.get_size().y



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	# movement
	var direction = Input.get_axis("ui_up", "ui_down")
	if direction:
		position.y += direction * player_speed * delta
	# border 
	position.y = clamp(position.y, player_heigth/2, window_heigth - player_heigth / 2)




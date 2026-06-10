extends StaticBody2D

var window_heigth: int
var player_heigth: int

var player_speed: int = 600

# Called when the node enters the scene tree for the first time.
func _ready():
	window_heigth = get_viewport_rect().size.y
	player_heigth = $ColorRect.get_size().y

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	# movement
	var direction = Vector2()
	var position_subtraction = $"../ball".position.y - position.y
	
	if position_subtraction == 0:
		direction = 0
	else:
		if abs(position_subtraction) > 20:
			direction = position_subtraction / abs(position_subtraction)
	
	
	if direction:
		position.y += direction * player_speed * delta
	# border 
	position.y = clamp(position.y, player_heigth/2, window_heigth - player_heigth/2)




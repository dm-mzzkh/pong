extends CharacterBody2D

var direction = Vector2.ZERO
var random = RandomNumberGenerator.new()
var speed_min = 300
var speed_max = 2000
var speed = speed_min


func _ready():
	random.randomize()


func born(side):
	var angle = randi() % 91 + 135 + 180 * side
	set_position(Vector2(576, 324))
	direction.x = cos(deg_to_rad(angle))
	direction.y = sin(deg_to_rad(angle))
	speed = speed_min



func _physics_process(delta):
	# Using move_and_collide.
	velocity = direction * speed
	var collision = move_and_collide(velocity * delta)
	
	if collision:
		if collision.get_collider().name == "wall":
			direction.y *= -1
			speed -= 100
		
		if collision.get_collider().name in ["player", "playerb", "bota", "botb"]:
			speed += 220

			var panel_distance: float
			
			if position.x < 500:
				
				panel_distance = $"../../game".PLAYERA.position.y - position.y
			else:
				panel_distance = $"../../game".PLAYERB.position.y - position.y
			
			if panel_distance > 0:
				if panel_distance > 60:
					direction.y = sin(-45)
			else:
				if panel_distance > -60:
					direction.y = sin(45)
			
			direction.x *= -1
		speed = clamp(speed, speed_min, speed_max)



func _on_gatea_body_entered(body):
	born($"../../game".get_side())
	$"../../game".points(1)


func _on_gateb_body_entered(body):
	born($"../../game".get_side())
	$"../../game".points(0)


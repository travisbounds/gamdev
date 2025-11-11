extends CharacterBody2D

var speed = 100

var player_state

func _physics_process(delta):
	var direction = Input.get_vector("left", "right", "up", "down")
	
	# this code is wrong
	if direction.x == 0 and direction.y == 0:
		player_state = "idle"
	elif direction.y == -1:
		player_state = "northbound"
	elif direction.y == 1:
		player_state = "southbound"
	elif direction.x == 1:
		player_state = "eastbound"
	elif direction.x == -1:
		player_state = "westbound"
	
	velocity = direction * speed
	move_and_slide()
	
	play_animations(direction)
	
func play_animations(direction):
	if player_state == "idle":
		$AnimatedSprite2D.play("idle")
	if player_state == "northbound":
		$AnimatedSprite2D.play("n-walk") 
	if player_state == "southbound":
		$AnimatedSprite2D.play("s-walk")
	if player_state == "eastbound":
		$AnimatedSprite2D.play("e-walk")
	if player_state == "westbound":
		$AnimatedSprite2D.play("w-walk")   

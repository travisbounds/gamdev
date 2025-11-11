extends CharacterBody2D


const SPEED = 100.0
var direction = Vector2.ZERO #starting direction
var player
var score = 0

func _ready():
	direction.x = [-1,1].pick_random()
	direction.y = [-1,1].pick_random()

func _physics_process(delta):
	if direction:
		velocity = direction * SPEED
	else:
		velocity = velocity.move_toward(Vector2.ZERO, SPEED)
	
	move_and_slide()
	
	#velocity = Vector2(speed, 0).rotated(rotation)
	#velocity.x = direction.x * SPEED
	#velocity.y = direction.y * SPEED
	
	#player = get_node("../player")
	#var collision_direction = (player.position - self.position).normalized()
	#print(collision_direction)
	#if collision_direction.y == 0: #left of ball
		#direction.y = direction.y * -1
	#if collision_direction.x == 0:
		#print(direction)		
		#direction.x = direction.x * -1
		#print(direction)
	#direction_y = direction_y * -1
#
	#var collision: KinematicCollision2D = move_and_collide(velocity * delta)
	#if collision:
		#var reflect = collision.get_remainder().bounce(collision.get_normal())
		#velocity = velocity.bounce(collision.get_normal())
		#move_and_collide(reflect)
		
	#move_and_collide(velocity * delta)

#func _on_impact_detection_body_entered(body):
	#if body.name == "player":
		##print("bounced off: player, gained a point")
		##print(direction)
		#score += 1
		#print("score: ", score)
	#elif body.name == "borders":
		##direction_x = direction_x * -1
		##direction_y = direction_y * -1
		##print("bounced off: border, lost a point")
		#score -= 1
		#print("score: ", score)

extends CharacterBody2D

const SPEED = 900.0
const JUMP_VELOCITY = -900.0
const MAX_JUMPS = 2  # normal jump + 1 double jump

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

# Variables
var max_valuables = 20
var valuables_collected = 0
var speed_stat = 100
var handsomeness = 100
var whiteness = 100
var money = 0


var jump_count = 0

func _physics_process(delta: float) -> void:
	# Add gravity
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		# Reset jumps when player touches the ground
		jump_count = 0

	# Handle jump
	if Input.is_action_just_pressed("jump") and jump_count < MAX_JUMPS:
		velocity.y = JUMP_VELOCITY
		jump_count += 1

	# Handle horizontal movement
	var direction := Input.get_axis("left", "right")
	if direction != 0:
		velocity.x = direction * SPEED

		# Flip sprite depending on direction
		anim.flip_h = direction < 0

		# Play run if on ground
		if is_on_floor():
			anim.play("run")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

		# Only play idle if on the floor
		if is_on_floor():
			anim.play("idle")

	# If in the air, override with jump animation
	if not is_on_floor():
		anim.play("jump")
		


	move_and_slide()


func _on_chest_chest_claimed(reward_value: int, sacrifice_type: String) -> void:
	# Add the gift's value
	money += reward_value

	# Apply sacrifice depending on type
	match sacrifice_type:
		"carry":
			max_valuables -= 5
		"speed":
			speed_stat -= 20
		"handsomeness":
			handsomeness -= 20
		"whiteness":
			whiteness -= 20


func _on_finish_line_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		print("Level Complete!")
		# You can show UI, load next level, or stop the game here

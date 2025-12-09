extends CharacterBody2D
# Importing variables
@onready var sprite: AnimatedSprite2D = $CollisionShape2D/AnimatedSprite2D

# Default Direction on Load
var last_direction := "down"

# Constants
const SPEED = 300.0

func handle_movement(delta: float) -> void:
	# Input vector (with fallback)
	var input_vector = Vector2(
		Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
		Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	)
	if input_vector == Vector2.ZERO:
		input_vector = Vector2(
			Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"),
			Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
		)

	velocity.x = input_vector.x * SPEED
	velocity.y = input_vector.y * SPEED
	if input_vector.length() > 0:
		if abs(input_vector.x) > abs(input_vector.y):
			if input_vector.x > 0:
				sprite.play("walk-right")
				last_direction = "right"
			else:
				sprite.play("walk-left")
				last_direction = "left"
		else:
			if input_vector.y > 0:
				sprite.play("walk-down")
				last_direction = "down"
			else:
				sprite.play("walk-up")
				last_direction = "up"
	else:
		sprite.play("idle-"+last_direction)
	
	
	
func _physics_process(delta: float) -> void:
	handle_movement(delta)
	move_and_slide()

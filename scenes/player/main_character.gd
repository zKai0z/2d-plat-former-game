extends CharacterBody2D

const SPEED = 310.0
const JUMP_VELOCITY = -660.0

@onready var sprite_2d: AnimatedSprite2D = $Sprite2D
@onready var hit_timer: Timer = $HitTimer

var is_hit = false

func _ready():
	# Ensure the timer is not running at start
	hit_timer.stop()


# Called when player takes damage
func take_damage():
	if not is_hit:
		is_hit = true
		sprite_2d.play("hits")
		hit_timer.start()


func _on_hit_timer_timeout() -> void:
	is_hit = false


# --- Mobile button signals ---
func _on_left_pressed():
	Input.action_press("ui_left")

func _on_left_released() -> void:
	Input.action_release("ui_left")

func _on_right_pressed() -> void:
	Input.action_press("ui_right")

func _on_right_released() -> void:
	Input.action_release("ui_right")

func _on_jump_pressed() -> void:
	Input.action_press("jump")

func _on_jump_released() -> void:
	Input.action_release("jump")


# --- Jump helper ---
func jump():
	velocity.y = JUMP_VELOCITY

func jump_side(x):
	velocity.y = JUMP_VELOCITY + 330
	velocity.x = x

# --- Main physics process ---
func _physics_process(delta: float) -> void:
	var direction = 0

	# Keyboard + Mobile unified
	if Input.is_action_pressed("ui_left"):
		direction -= 1
	if Input.is_action_pressed("ui_right"):
		direction += 1

	# Jump input
	if Input.is_action_just_pressed("jump") and is_on_floor():
		jump()

	# Horizontal movement (only if not hit)
	if not is_hit:
		if direction != 0:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, 50)

	# Gravity
	if not is_on_floor():
		velocity.y += get_gravity().y * delta

	# Sprite flip
	if direction < 0:
		sprite_2d.flip_h = true
	elif direction > 0:
		sprite_2d.flip_h = false

	# Animation logic
	if is_hit:
		sprite_2d.play("hits")
	else:
		if is_on_floor():
			if abs(velocity.x) > 1:
				sprite_2d.play("running")
			else:
				sprite_2d.play("default")
		else:
			if velocity.y < 0:
				sprite_2d.play("jumping")
			else:
				sprite_2d.play("dropping")

	# Apply movement
	move_and_slide()

extends CharacterBody2D

@onready var line = $Line2D
var old_mouse_pos : Vector2 = Vector2(0, 0)
var mouse_pos : Vector2

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const SWING_SPEED = 50.0

var hooked : bool = false
var hookpoint : Node2D

func _process(_delta: float) -> void:
	mouse_pos = get_local_mouse_position()
	if mouse_pos != old_mouse_pos:
		old_mouse_pos = mouse_pos
		line.set_point_position(1, mouse_pos)

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	#if Input.is_action_just_pressed("hook") and hooked == false:
		#hooked = true
		#hookpoint_pos = mouse_pos

	if not hooked:
		# Handle jump.
		if Input.is_action_just_pressed("up") and is_on_floor():
			velocity.y = JUMP_VELOCITY

		# Get the input direction and handle the movement/deceleration.
		var direction := Input.get_axis("left", "right")
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
	else:
		pass

	move_and_slide()

func _draw():
	draw_circle(Vector2(0,0), 20.0, Color.BLUE)
	draw_circle(Vector2(0,0), 16.0, Color.BLACK)
	draw_circle(Vector2(0,0), 10.0, Color.BLUE)

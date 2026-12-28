extends Character

var last_movement_direction := Vector2.RIGHT
var movement_direction : Vector2
@export var dash_speed : int
@export var dash_length : float
@onready var dash_timer: Timer = $DashTimer

func _ready() -> void:
	dash_timer.wait_time = dash_length

func handle_movement():
	super()
	handle_dash()
	handle_jump()
	
func get_direction() -> Vector2:
	movement_direction = Input.get_vector("Move Left", "Move Right", "Move Up", "Move Down")
	if movement_direction != Vector2.ZERO:
		last_movement_direction = movement_direction 
	return movement_direction
	
func handle_state():
	if not dash_timer.is_stopped():
		state = STATE.Dash
		print("dashing")
	else:
		super()
func handle_dash():
	if Input.is_action_just_pressed("Dash") and dash_timer.is_stopped():
		dash_timer.start()
	if not dash_timer.is_stopped():
		velocity += last_movement_direction * dash_speed
	if Input.is_action_just_released("Dash"):
		dash_timer.stop()

func handle_jump():
	if Input.is_action_just_pressed("Jump"):
		velocity_z = jump_velocity
		
	

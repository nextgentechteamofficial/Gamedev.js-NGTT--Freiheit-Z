class_name Character
extends CharacterBody2D

@export var speed : float
@export var health: float
@export var damage: float
@export_category("Height Gravity")
@export var jump_velocity : float
@export var gravity : float

@export_category("Transform Z")
@export var z := 0.0
var velocity_z := 0.0
var floor_height := 0.0


@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var character_sprite: Sprite2D = $CharacterSprite

enum STATE {Idle, Walk, Dash}
var state := STATE.Idle


func _physics_process(_delta: float) -> void:
	handle_movement()
	handle_state()
	handle_animations()
	move_and_slide()
	flip_sprites()

func handle_movement():
	velocity = get_direction() * get_speed()
func handle_state():
	if velocity.length() > 0.0:
		state = STATE.Walk
	else:
		state = STATE.Idle	
func get_direction() -> Vector2:
	return Vector2.ZERO
func get_speed() -> int:
	return speed
func handle_animations():
	match state:
		STATE.Idle:
			animation_player.play("Idle")
		STATE.Walk:
			animation_player.play("Walking")
func flip_sprites():
	if velocity.x != 0:
		character_sprite.flip_h = velocity.x < 0

class_name Character
extends CharacterBody2D

@export var speed : int
@export var health: int
@export var damage: int
@export var jump_velocity : int

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var character_sprite: Sprite2D = $CharacterSprite

enum STATE {Idle, Walk}
var state := STATE.Idle


func _physics_process(delta: float) -> void:
	velocity = get_direction() * speed
	handle_state()
	handle_animations()
	move_and_slide()
	flip_sprites()
	
func handle_state():
	if velocity.length() > 0.0:
		state = STATE.Walk
	else:
		state = STATE.Idle	
func get_direction() -> Vector2:
	return Vector2.ZERO

func handle_animations():
	match state:
		STATE.Idle:
			animation_player.play("Idle")
		STATE.Walk:
			animation_player.play("Walking")
func flip_sprites():
	if velocity.x != 0:
		character_sprite.flip_h = velocity.x < 0

extends CharacterBody2D
class_name Player

enum ControlScheme {CPU, P1, P2}

@export var control_scheme: ControlScheme
@export var speed :float 

@onready var animation_player: AnimationPlayer = %AnimationPlayer
@onready var player_sprite: Sprite2D = %PlayerSprite

var heading: Vector2

func _process(_delta: float) -> void:
	if control_scheme == ControlScheme.CPU:
		pass
	else:
		handle_human_movement()
		handle_movement_animations()
		handle_heading()
		flip_sprite()
	
	move_and_slide()

func handle_human_movement() -> void:
	var direction = KeyUtils.get_input_vector(control_scheme)
	velocity = direction * speed


func handle_movement_animations() -> void:
	if velocity.length() > 0:
		animation_player.play("run")
	else:
		animation_player.play("idle")

func handle_heading() -> void:
	if velocity.x > 0:
		heading = Vector2.RIGHT
	if velocity.x < 0:
		heading = Vector2.LEFT

func flip_sprite() -> void:
	if heading == Vector2.RIGHT:
		player_sprite.flip_h = false
	elif heading == Vector2.LEFT:
		player_sprite.flip_h = true

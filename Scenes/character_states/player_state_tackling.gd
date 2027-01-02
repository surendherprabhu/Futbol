extends PlayerState
class_name PlayerStateTackling

const DURATION_PRIOR_RECOVERY := 200
const GROUND_FRICTION := 250.0

var time_start_tackle := Time.get_ticks_msec()
var is_tackle_complete := false

func _enter_tree() -> void:
	animation_player.play("tackle")


func _process(delta: float) -> void:
	if not is_tackle_complete:
		player.velocity = player.velocity.move_toward(Vector2.ZERO , delta * GROUND_FRICTION)
		if player.velocity == Vector2.ZERO:
			is_tackle_complete = true
			time_start_tackle = Time.get_ticks_msec()
	elif Time.get_ticks_msec() - time_start_tackle > DURATION_PRIOR_RECOVERY:
		state_transition_requested.emit(player.State.RECOVERING)

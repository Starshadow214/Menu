class_name PlayerMeleeState extends PlayerBaseState

## TODO: Make variable start/end lag time based on different attacks. Spawn unique attacks
## as children of player. Track hits on each attack, de-activating the hitbox once a max is reached.
## Calculate damage on attack node.

signal start_lag_complete
var start_lag_timer : Timer

signal end_lag_complete
var end_lag_timer : Timer

## Called when we first enter the scene.
func enter(player: Player) -> void:
	pass


## Called when we exit a state.
func exit(_player: Player) -> void:
	pass


## Called before update() is called, allows for state changes.
func pre_update(player: Player) -> void:
	pass


## Called for every physics frame inside of this state.
func update(player: Player, delta: float) -> void:
	player.calculate_velocity_using_input(Vector2i.ZERO,delta)

class_name PlayerJumpState extends PlayerBaseState
var can_jump : bool = true
## Called when we first enter the scene.
func enter(player: Player) -> void:
	# Set player's number of jumps integer variable to 1 less. (default max 2)
	player.stats.set("Jumps", (player.stats.get("Jumps") - 1))
	player.velocity.y = 0
	player.velocity.y -= player.stats.get("Jump Height") * player.stats.get("Jump Mult")
	


## Called when we exit a state.
func exit(_player: Player) -> void:
	pass


## Called before update() is called, allows for state changes.
func pre_update(player: Player) -> void:
	if player.is_on_floor():
		player.change_state_to(PlayerStates.FALLLAG)
	else:
		player.change_state_to(PlayerStates.FALL)


## Called for every physics frame inside of this state.
func update(player: Player, delta: float) -> void:
	player.calculate_velocity_using_input(player.input_direction(),delta)

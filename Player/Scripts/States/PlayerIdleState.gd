class_name PlayerIdleState extends PlayerBaseState

## Called when we first enter the scene.
func enter(_player: Player) -> void:
	pass


## Called when we exit a state.
func exit(_player: Player) -> void:
	pass


## Called before update() is called, allows for state changes.
func pre_update(player: Player) -> void:  
	if Input.is_action_just_pressed("Jump") and player.stats.get("Jumps") > 0:
		player.change_state_to(PlayerStates.JUMP)
	
	elif !player.stamina_drained() and Input.is_action_pressed("Sprint") and player.input_direction().x != 0:
		player.change_state_to(PlayerStates.RUN)
	
	elif player.input_direction().x != 0:
		player.change_state_to(PlayerStates.WALK)
	
	elif player.input_direction() == Vector2i.ZERO:
		return
	
	if !player.is_on_floor():
		player.change_state_to(PlayerStates.FALL)

## Called for every physics frame inside of this state.
func update(player: Player, delta: float) -> void:
	player.calculate_velocity_using_input(player.input_direction(),delta)

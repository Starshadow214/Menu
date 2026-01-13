class_name PlayerFallLagState extends PlayerBaseState

signal lag_complete
var lag_timer : Timer
var fall_lag_wait_time = 0.2

## Called when we first enter the scene.
func enter(player: Player) -> void:
	
	# For 0.2 seconds after landing, you are stuck in Fall Lag state unless you jump.
	lag_timer = Timer.new()
	lag_timer.one_shot = true
	lag_timer.connect("timeout", _on_lag_timer_timeout.bind())
	player.add_child(lag_timer)
	lag_timer.start(fall_lag_wait_time)

## Called when we exit a state.
func exit(_player: Player) -> void:
	#Spawn particle?
	pass


## Called before update() is called, allows for state changes.
func pre_update(player: Player) -> void:
	
	if player.is_on_floor():
		if Input.is_action_just_pressed("Jump") and player.stats.get("Jumps") > 0:
			player.change_state_to(PlayerStates.JUMP)
	# Check for changes in player state.
	await lag_complete
	
	player.stats.set("Jumps", player.stats.get("Max Jumps"))
		
	if !player.stamina_drained() and Input.is_action_pressed("Sprint") and player.input_direction().x != 0:
		player.change_state_to(PlayerStates.RUN)
		
	elif player.input_direction().x != 0:
		player.change_state_to(PlayerStates.WALK)
		
	elif player.input_direction() == Vector2i.ZERO:
		player.change_state_to(PlayerStates.IDLE)


## Called for every physics frame inside of this state.
func update(player: Player, delta: float) -> void:
	player.calculate_velocity_using_input(player.input_direction(),delta)

func _on_lag_timer_timeout() -> void:
	lag_complete.emit()
	lag_timer.queue_free()

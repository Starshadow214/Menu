class_name PlayerWalkState extends PlayerBaseState

var coyote_time : float = 0.25
var coyote_timer : Timer

## Called when we first enter the scene.
func enter(player: Player) -> void:
	pass


## Called when we exit a state.
func exit(player: Player) -> void:
	pass


## Called before update() is called, allows for state changes.
func pre_update(player: Player) -> void:
	if player.is_on_floor():
		if Input.is_action_pressed("Jump") and player.stats.get("Jumps") > 0:
			player.change_state_to(PlayerStates.JUMP)
		
		elif !player.stamina_drained() and Input.is_action_pressed("Sprint") and player.input_direction().x != 0:
			player.change_state_to(PlayerStates.RUN)
		
		elif player.input_direction().x != 0:
			return
		
		elif player.input_direction() == Vector2i.ZERO:
			player.change_state_to(PlayerStates.IDLE)
	
	elif !player.is_on_floor():
		if !player.has_node("CoyoteTimer"):
			_create_coyote_timer(player)
			player.velocity.x = player.velocity.x/2
			
			player.change_state_to(PlayerStates.FALL)

## Called for every physics frame inside of this state.
func update(player: Player, delta: float) -> void:
	player.calculate_velocity_using_input(player.input_direction(),delta)

func _on_coyote_timer_timeout(player: Player) -> void:
	if player.stats.get("Jumps") == player.stats.get("Max Jumps"):
		player.stats.set("Jumps", (player.stats.get("Jumps") - 1))
	
	coyote_timer.queue_free()

func _create_coyote_timer(player: Player) -> void:
	coyote_timer = Timer.new()
	coyote_timer.name = "CoyoteTimer"
	coyote_timer.one_shot = true
	coyote_timer.autostart = false
	coyote_timer.connect("timeout", _on_coyote_timer_timeout.bind(player))
	player.add_child(coyote_timer)
	coyote_timer.start(coyote_time)

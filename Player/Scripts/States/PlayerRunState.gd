class_name PlayerRunState extends PlayerBaseState

var stamina_regen_timer : Timer
var stamina_regen_wait_time = 2.0
var timer_created : bool = false

var coyote_time : float = 0.25
var coyote_timer : Timer

## Called when we first enter the scene.
func enter(player: Player) -> void:
	player.is_stamina_regen = false
	
	if !player.has_node("StaminaRegenTimer"):
		stamina_regen_timer = Timer.new()
		stamina_regen_timer.name = "StaminaRegenTimer"
		stamina_regen_timer.one_shot = true
		stamina_regen_timer.autostart = true
		stamina_regen_timer.connect("timeout", _on_stamina_regen_timer_timeout.bind(player))
		player.add_child(stamina_regen_timer)
		timer_created = true


## Called when we exit a state.
func exit(_player: Player) -> void:
	if stamina_regen_timer:
		stamina_regen_timer.start(stamina_regen_wait_time)

## Called before update() is called, allows for state changes.
func pre_update(player: Player) -> void:
	if player.is_on_floor():
		if Input.is_action_pressed("Jump") and player.stats.get("Jumps") > 0:
			player.change_state_to(PlayerStates.JUMP)
		
		elif !player.stamina_drained() and Input.is_action_pressed("Sprint") and player.input_direction().x != 0:
			return
		
		elif player.input_direction().x != 0:
			player.change_state_to(PlayerStates.WALK)
		
		elif player.input_direction() == Vector2i.ZERO:
			player.change_state_to(PlayerStates.IDLE)
	
	elif !player.is_on_floor():
		if !player.has_node("CoyoteTimer"):
			_create_coyote_timer(player)
			
			player.change_state_to(PlayerStates.FALL)


## Called for every physics frame inside of this state.
func update(player: Player, delta: float) -> void:
	player.calculate_velocity_using_input(player.input_direction(),delta)
	
	var new_stamina = player.stats.get("Stamina") - (player.stats.get("Stamina Drain") * player.stats.get("Stamina Drain Mult") * delta)
	player.stats.set("Stamina",new_stamina)
	player.is_stamina_regen = false

func _on_stamina_regen_timer_timeout(player: Player):
	player.is_stamina_regen = true

func _create_coyote_timer(player: Player) -> void:
	coyote_timer = Timer.new()
	coyote_timer.name = "CoyoteTimer"
	coyote_timer.one_shot = true
	coyote_timer.autostart = false
	coyote_timer.connect("timeout", _on_coyote_timer_timeout.bind(player))
	player.add_child(coyote_timer)
	coyote_timer.start(coyote_time)

func _on_coyote_timer_timeout(player: Player) -> void:
	if player.stats.get("Jumps") == player.stats.get("Max Jumps"):
		player.stats.set("Jumps", (player.stats.get("Jumps") - 1))
	
	coyote_timer.queue_free()

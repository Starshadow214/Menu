class_name Player extends CharacterBody2D

var is_stamina_regen : bool = false

var friction = 80
var air_friction = 20

var abilities : Dictionary = {
	"Tackle" = 0,
	"Attack" = 1
	}

var stats : Dictionary = {}

var stats_persist : Dictionary = {
	"Max HP" = 100.0,
	"HP" = 100.0,
	
	"HP Mult" = 1.0,
	"HP Regen" = 1.0,
	"HP Regen Mult" = 1.0,
	
	"Max MP" = 100.0,
	"MP" = 100.0,
	
	"MP Mult" = 1.0,
	"MP Regen" = 1.0,
	"MP Regen Mult" = 1.0,
	
	"Max Stamina" = 100.0,
	"Stamina" = 100.0,
	
	"Stamina Mult" = 1.0,
	"Stamina Regen" = 1.0,
	"Stamina Regen Mult" = 1.0,
	
	"Stamina Drain" = 33.0,
	"Stamina Drain Mult" = 1.0,
	
	"Walk Speed" = 250,
	"Walk Mult" = 1.0,
	"Run Mult" = 1.5,
	
	"Max Jumps" = 2,
	"Jumps" = 2,
	"Jump Height" = 350,
	"Jump Mult" = 1.0,
	"Strafe Mult" = 0.8,
	
	"Main Stat" = 1,
	"Secondary Stat" = 1,
	"Attack Speed" = 1.0,
	"Damage Mult" = 1.0,
	"Knockback Mult" = 1.0,
	
	"Drop Rate" = 1.0,
	"Money Rate" = 1.0,
	"Experience Rate" = 1.0,
	
	"Experience" = 0,
	"Level" = 1,
	
	}

@onready var sprite: AnimatedSprite2D = $PlayerSprite


@export var state: PlayerBaseState = PlayerStates.FALL
func change_state_to(next_state: PlayerBaseState) -> void:
	state.exit(self)
	state = next_state
	state.enter(self)


func _ready():
	add_child(ui_instance)
	
	initialize_stats()
	state.enter(self)
	
	initialize_ui()

func _physics_process(delta):
	input_direction()
	state.pre_update(self)
	state.update(self, delta)
	move_and_slide()
	
	if is_stamina_regen:
		regen_stamina()
	
	initialize_ui()

## Returns Player input in the form of Vector2(x, y) (Ranged from -1 -> 1).
func input_direction() -> Vector2i:
	var input_vector : Vector2i
	@warning_ignore("narrowing_conversion")
	var x_input : int = Input.get_action_strength("Move Right") - Input.get_action_strength("Move Left")
	@warning_ignore("narrowing_conversion")
	var y_input : int = Input.get_action_strength("Move Down") - Input.get_action_strength("Move Up")
	input_vector = Vector2i(x_input,y_input)
	return input_vector

## Returns normalized vector between 0-1 for each input direction. Use for calculating diagonal
## Velocities.
func normalize_input_direction(input: Vector2) -> Vector2:
	var input_n = input.normalized()
	
	return input_n

## Returns TRUE if Player Stamina is at or below 0.
func stamina_drained() -> bool:
	return stats.get("Stamina") <= 0

## Applies gravity when the player is not grounded, with strength dependent on whether the player 
## holds jump.
func gravity(_delta) -> void:
	if !is_on_floor():
		if Input.is_action_pressed("Jump"):
			velocity.y += PhysicsServer2D.AREA_PARAM_GRAVITY * 12
		else:
			velocity.y += PhysicsServer2D.AREA_PARAM_GRAVITY * 18

func calculate_velocity_using_input(input : Vector2i, delta) -> void:
	if is_on_floor():
		if !stamina_drained() and Input.is_action_pressed("Sprint") and input.x != 0:
			velocity.x = (input.x * stats.get("Walk Speed") * stats.get("Walk Mult") * stats.get("Run Mult"))
		
		elif input.x != 0:
			velocity.x = (input.x * stats.get("Walk Speed") * stats.get("Walk Mult"))
		
		if input.x == 0:
			velocity.x = lerpf(velocity.x,0,(delta * friction))
	
	if !is_on_floor():
		gravity(delta)
		if input.x != 0:
				velocity.x = lerpf(velocity.x,(input.x * stats.get("Walk Speed") * stats.get("Strafe Mult")), delta)
		
		if input.x == 0:
			velocity.x = lerpf(velocity.x,0,(delta / 4.0))

## Sync stats to persistent stats Dictionary. Removes temporary buffs.
func initialize_stats():
	stats = stats_persist

## So long as the player's stamina is below the max threshold, restore stamina at the rate of
## Stamina Regen * Stamina Regen Mult
func regen_stamina():
	if stats.get("Stamina") < stats.get("Max Stamina"):
		stats.set("Stamina", (stats.get("Stamina") + (stats.get("Stamina Regen") * stats.get("Stamina Regen Mult"))))
	else:
		stats.set("Stamina", (stats.get("Max Stamina")))
		return

@export var ui : PackedScene = preload("res://Prototype/player_ui.tscn")
var ui_instance = ui.instantiate()
func initialize_ui():
	
	# Set progress bar length.
	# Connect Max Value of progress bar.
	# Connect Current Value of progress bar.
	# Connect Current Value to Rich Text Label
	
	var experience_bar : TextureProgressBar = ui_instance.find_child("TextureProgressBar")
	
	var hp_bar : ProgressBar = ui_instance.find_child("ProgressBar1")
	var hp_label : RichTextLabel = ui_instance.find_child("RichTextLabel1")
	
	hp_bar.custom_minimum_size.x = (3 * stats.get("Max HP"))
	hp_bar.max_value = stats.get("Max HP")
	hp_bar.value = stats.get("HP")
	hp_label.set_text(str("[color=#ee8695]",int(stats.get("HP")),"[/color]"))
	
	var mp_bar : ProgressBar = ui_instance.find_child("ProgressBar2")
	var mp_label : RichTextLabel = ui_instance.find_child("RichTextLabel2")
	
	mp_bar.custom_minimum_size.x = (3 * stats.get("Max MP"))
	mp_bar.max_value = stats.get("Max MP")
	mp_bar.value = stats.get("MP")
	mp_label.set_text(str("[color=#6f78d6]",int(stats.get("MP")),"[/color]"))
	
	var stamina_bar : ProgressBar = ui_instance.find_child("ProgressBar3")
	var stamina_label : RichTextLabel = ui_instance.find_child("RichTextLabel3")
	
	stamina_bar.custom_minimum_size.x = (3 * stats.get("Max Stamina"))
	stamina_bar.max_value = stats.get("Max Stamina")
	stamina_bar.value = stats.get("Stamina")
	stamina_label.set_text(str("[color=#9bfbb8]",int(stats.get("Stamina")),"[/color]"))

extends Node

signal transition_complete
signal fadeout_complete
@onready var animation_player = $AnimationPlayer
@onready var transition_shade = $TransitionCanvasLayer/TransitionShade

@onready var main_menu : PackedScene = preload("res://Resources/Menu/main_menu.tscn")
@onready var settings_menu : PackedScene = preload("res://Resources/Menu/settings_menu.tscn")
@onready var world_1 : PackedScene = preload("res://Resources/Worlds/world_1.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	transition_shade.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func fade_in():
	transition_shade.show()
	animation_player.play("Fade In")
	await animation_player.animation_finished
	transition_complete.emit()
	transition_shade.hide()

func fade_out():
	transition_shade.show()
	animation_player.play_backwards("Fade In")
	await animation_player.animation_finished
	fadeout_complete.emit()

# Given a PackedScene variable, transition from the current scene to the PackedScene with a fade.
func fade_scene_to(scene_name : String):
	var current_scene
	#TODO: Figure out how to retreive current scene, including nodes that aren't in group 'Menu'.
	if get_tree().get_node_count_in_group("Menu") > 0:
		current_scene = get_tree().get_first_node_in_group("Menu")
	elif get_tree().get_node_count_in_group("World") > 0:
		current_scene = get_tree().get_first_node_in_group("World")
	
	fade_out()
	
	await fadeout_complete
	match scene_name:
		"Main Menu":
			var menu = main_menu.instantiate()
			get_tree().get_first_node_in_group("Game").add_child(menu)
			current_scene.queue_free()
		"Settings Menu":
			var menu = settings_menu.instantiate()
			get_tree().get_first_node_in_group("Game").add_child(menu)
			current_scene.queue_free()
		"World 1":
			var world = world_1.instantiate()
			get_tree().get_first_node_in_group("Game").add_child(world)
			current_scene.queue_free()
	
	fade_in()

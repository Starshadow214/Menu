extends VFlowContainer

signal button_pressed(String)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_new_game_button_pressed() -> void:
	button_pressed.emit("New Game")


func _on_continue_button_pressed() -> void:
	button_pressed.emit("Continue")


func _on_settings_button_pressed() -> void:
	button_pressed.emit("Settings")


func _on_quit_button_pressed() -> void:
	button_pressed.emit("Quit")


func _on_load_button_pressed() -> void:
	button_pressed.emit("Load")

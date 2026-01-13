extends Control

func _ready():
	pass

func _on_button_pressed(button : String):
	match button:
		"New Game":
			SceneTransition.fade_scene_to("World 1")
		"Continue":
			pass
		"Load":
			pass
		"Settings":
			SceneTransition.fade_scene_to("Settings Menu")
		"Quit":
			get_tree().quit()

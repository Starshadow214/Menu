extends TabContainer

#TODO: Create a resource file with persistent JSON save data for selected settings
#GRAPHICS: Create check for FPS counts that aren't commonly supported on menu exit

func _on_back_button_pressed():
	SceneTransition.fade_scene_to("Main Menu")

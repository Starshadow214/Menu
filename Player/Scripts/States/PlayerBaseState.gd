class_name PlayerBaseState extends Resource

## Called when we first enter the scene.
func enter(player: Player) -> void:
	pass


## Called when we exit a state.
func exit(player: Player) -> void:
	pass


## Called before update() is called, allows for state changes.
func pre_update(player: Player) -> void:
	pass


## Called for every physics frame inside of this state.
func update(player: Player, delta: float) -> void:
	pass

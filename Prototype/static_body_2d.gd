extends StaticBody2D
@onready var interactable: Area2D = $Interactable
@onready var sprite: Sprite2D = $Sprite2D

func _ready() -> void:
	interactable.interact = _on_interact

func _on_interact():
	if interactable.is_interactable:
		sprite.set_frame(3)
		interactable.is_interactable = false
		sprite.material.set_shader_parameter("active",bool(false))
		print("Chicken interacted!")


func _on_interactable_area_entered(_area: Area2D) -> void:
	if interactable.is_interactable:
		sprite.material.set_shader_parameter("active",bool(true))

func _on_interactable_area_exited(_area: Area2D) -> void:
	sprite.material.set_shader_parameter("active",bool(false))

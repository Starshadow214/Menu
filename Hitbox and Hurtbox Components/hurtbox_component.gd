extends Area2D

## Base Hurtbox Component does not have a collision layer or mask. Assign before use.

var parent = get_parent()

func _on_hurtbox_entered(damage: int) -> void:
	parent.stats.set("HP",(parent.stats.get("HP") - damage))
	parent.hp_bar.value = parent.stats.get("HP")
	parent.hp_label.set_text(str("[color=#ee8695]",int(parent.stats.get("HP")),"[/color]"))

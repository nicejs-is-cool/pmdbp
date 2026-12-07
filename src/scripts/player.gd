@tool
extends Actor

class_name Player
@onready var animation_tree: AnimationTree = $AnimationTree

func _on_animation_tree_animation_started(anim_name: StringName) -> void:
	print("[tree] animation started: ", anim_name)
	if anim_name.begins_with("AnimData/"):
		var ad_name = anim_name.replace("AnimData/", "")
		if ad_name != _current_spritesheet:
			_set_spritesheet(ad_name)

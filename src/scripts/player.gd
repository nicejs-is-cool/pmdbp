@tool
extends Actor

class_name Player

signal moved

@onready var animation_tree: AnimationTree = $AnimationTree
@export var movement_component: MovementComponent
@onready var input_component: InputComponent = %InputComponent
@onready var sprite_dir_controller: SpriteDirectionControllerComponent = %SpriteDirectionControllerComponent

func _ready() -> void:
	if movement_component is GridMovementComponent:
		movement_component.tween_finished.connect(func(): moved.emit())
	super._ready()

func _on_animation_tree_animation_started(anim_name: StringName) -> void:
	print("[tree] animation started: ", anim_name)
	if anim_name.begins_with("AnimData/"):
		var ad_name = anim_name.replace("AnimData/", "")
		if ad_name != _current_spritesheet:
			_set_spritesheet(ad_name)

func _physics_process(delta: float) -> void:
	if Engine.is_editor_hint(): return
	input_component.update()
	movement_component.input_direction = input_component.input_direction
	movement_component.tick(delta)
	sprite_dir_controller.input_direction = input_component.input_direction
	sprite_dir_controller.tick()

func _on_input_component_direction_update() -> void:
	return

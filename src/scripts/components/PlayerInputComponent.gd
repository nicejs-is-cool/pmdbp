class_name InputComponent extends Component

signal direction_update

## If set to true, input_direction will not be normalized. Utilized for grid movement.
@export var absolute_direction_mode: bool = false
var input_direction := Vector2.ZERO

var _actions: Array[StringName] = [&"move_up", &"move_left", &"move_right", &"move_down"]

func update() -> void:
	if absolute_direction_mode: # good chance this code breaks horribly with joysticks
		var x = Input.get_axis("move_left", "move_right")
		var y = Input.get_axis("move_up", "move_down")
		input_direction = Vector2(x, y)
		if _actions.any(func(a): return Input.is_action_just_pressed(a)): # note if two actions are pressed at once this code seems to implode, it cant tell which one was pressed last
			direction_update.emit()
		return
	input_direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")

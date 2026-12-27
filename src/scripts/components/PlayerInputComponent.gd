class_name InputComponent extends Component

## If set to true, input_direction will not be normalized. Utilized for grid movement.
@export var absolute_direction_mode: bool = false
var input_direction := Vector2.ZERO

func update() -> void:
	if absolute_direction_mode: # good chance this code breaks horribly with joysticks
		var x = Input.get_axis("move_left", "move_right")
		var y = Input.get_axis("move_up", "move_down")
		input_direction = Vector2(x, y)
		return
	input_direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")

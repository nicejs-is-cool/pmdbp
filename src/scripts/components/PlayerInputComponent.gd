class_name InputComponent extends Component

### If set to true, input_direction will be updated with either 1 or 0, with no inbetween.
@export var absolute_direction_mode: bool = false
var input_direction := Vector2.ZERO

func update() -> void:
	input_direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")

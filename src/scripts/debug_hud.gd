extends CanvasLayer

@onready var position_label: Label = $DebugHUD/PositionLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_positions(real_pos: Vector3, next_real_pos: Vector3, grid_pos: Vector2i, next_grid_pos: Vector3):
	position_label.text = """Real Position: vec3(%f, %f, %f)
Next Real Position: vec3(%f, %f, %f)
Current Grid Position: vec2i(%d, %d)
Next Grid 3D Position: vec3(%f, %f, %f)""" % [real_pos.x, real_pos.y, real_pos.z, next_real_pos.x, next_real_pos.y, next_real_pos.z, grid_pos.x, grid_pos.y, next_grid_pos.x, next_grid_pos.y, next_grid_pos.z]

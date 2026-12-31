@tool
class_name Enemy extends Actor

@onready var grid_movement_component: GridMovementComponent = %GridMovementComponent
@onready var debug_mesh: MeshInstance3D = $"../../DebugMesh"
var grid_utils: MapGridMovementUtils
var path: Array[Vector2i] = []
var path_index: int = 1
@export var debug_draw_pathfinding: bool = false

func _ready() -> void:
	grid_movement_component.input_direction = Vector2.DOWN
	grid_movement_component.grid_utils = grid_utils
	super._ready()
	

func draw_path_lines():
	var im: ImmediateMesh = debug_mesh.mesh
	im.clear_surfaces()
	im.surface_begin(Mesh.PRIMITIVE_LINES)
	"""im.surface_set_normal(Vector3(0, 0, 1))
	im.surface_set_uv(Vector2(0, 0))
	im.surface_add_vertex(Vector3(-1, -1, 0))
	im.surface_set_normal(Vector3(0, 0, 1))
	im.surface_set_uv(Vector2(0, 1))
	im.surface_add_vertex(Vector3(-1, 1, 0))
	im.surface_set_normal(Vector3(0, 0, 1))
	im.surface_set_uv(Vector2(1, 1))
	im.surface_add_vertex(Vector3(1, 1, 0))"""
	"""for i in path.slice(path_index):
		im.surface_set_normal(Vector3(0, 0, 1))
		im.surface_set_uv(Vector2(0, 0))
		im.surface_add_vertex(global_position - grid_utils.To3DPosition(i, 0))"""
	for i in range(1, path.size(), 1):
		var cur = path[i]
		var prev = path[i-1]
		im.surface_set_normal(Vector3(0, 0, 1))
		im.surface_set_uv(Vector2(0, 0))
		im.surface_add_vertex(grid_utils.To3DPosition(prev, 0))
		im.surface_add_vertex(grid_utils.To3DPosition(cur, 0))
		

	im.surface_end()

func update_path(path: Array[Vector2i]):
	self.path = path
	path_index = 1

func _find_path_index_with_position(pos: Vector2i):
	for i in range(path.size()):
		var loc: Vector2i = path[i]
		if loc == pos: return i
	return -1

func _process_path():
	if path_index >= path.size() or path.size() == 1:
		grid_movement_component.input_direction = Vector2.ZERO
		return
	var next_path_part := path[path_index] # this code will implode if theres ever a desync
	var path_part := path[path_index-1]
	if path_part != grid_utils.To2DPosition(position):
		print("path_part has desynced!! ", path_part, " ", grid_utils.To2DPosition(position))
		var new_index = _find_path_index_with_position(grid_utils.To2DPosition(position))
		if new_index == -1:
			print("couldnt find position in path, we're fucked")
		path_part = path[new_index]
		if new_index+1 < path.size(): next_path_part = path[new_index+1]
		path_index = new_index
	var path_diff = next_path_part - path_part
	#print(path_diff)
	grid_movement_component.input_direction = path_diff
	if path_index + 1 > path.size():
		grid_movement_component.input_direction = Vector2.ZERO
		return
	path_index += 1

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("debug1"):
		force_tick(delta)

func force_tick(delta: float) -> void:
	_process_path()
	grid_movement_component.tick(delta)
	if debug_draw_pathfinding: draw_path_lines()

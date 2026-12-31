class_name GridMovementComponent extends MovementComponent

signal tween_finished

@export var tween_duration: float = 0.35
@export var grid_tile_size: float = 2.0
@export var gravity_raycast: RayCast3D
@export var debug_mode: bool = false
var grid_utils: MapGridMovementUtils

var is_moving := false

func _vec3_to_2(vec3: Vector3) -> Vector2:
	return Vector2(vec3.x, vec3.z)

func _get_tile_at(loc: Vector3) -> Tile:
	return DungeonManager.GetContext().GetTile(int(loc.x), int(loc.z))

func can_move_to(_current_position: Vector2i, next_position: Vector2i) -> bool:
	return grid_utils.CanMoveToTile(next_position)

func get_grid_position() -> Vector2i:
	#var charpos = (character.position / grid_tile_size).floor()
	# return Vector2i(charpos.x, charpos.z)
	return grid_utils.To2DPosition(character.position)

func _enemy_at(loc: Vector2):
	var enemies: Array = DungeonManager.GetMap().GetEnemies()
	for enemy in enemies:
		var eloc: Vector2 = enemy.GetLocVector()
		if eloc.is_equal_approx(loc): return enemy
	return null

func move():
	if input_direction:
		if not is_moving:
			#var next_grid_3d_position = (character.position / grid_tile_size) + Vector3(input_direction.x, 0, input_direction.y)
			#var next_position = next_grid_3d_position * grid_tile_size
			#DebugHud.update_positions(character.position, next_position, get_grid_position(), next_grid_3d_position)
			#if _get_tile_at(next_grid_3d_position).ID != 1 or _enemy_at(_vec3_to_2(next_grid_3d_position.floor())) != null:
				#print("will collide, returning")
			#	return
			var current_position := get_grid_position()
			var next_position := Vector2(current_position) + input_direction
			var target_3d_pos := grid_utils.To3DPosition(next_position, character.position.y)
			if not can_move_to(current_position, Vector2i(next_position)) and not debug_mode:
				#print("attempt to move to ", next_position, " failed")
				return
			if debug_mode:
				print("moving from ", current_position, " to ", next_position, " input_dir=", input_direction)
			is_moving = true
			var tween = create_tween()
			tween.tween_property(character, "position", target_3d_pos, tween_duration)
			tween.tween_callback(move_false)

func move_false():
	is_moving = false
	tween_finished.emit()

func tick(delta: float) -> void:
	if gravity_raycast and gravity_enabled:
		var collider := gravity_raycast.get_collider()
		if collider == null:
			character.position += character.get_gravity() * delta
	move()

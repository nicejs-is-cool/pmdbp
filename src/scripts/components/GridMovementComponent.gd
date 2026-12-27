class_name GridMovementComponent extends MovementComponent

signal tween_finished

@export var tween_duration: float = 0.35
@export var grid_tile_size: float = 1.0
@export var gravity_raycast: RayCast3D

var grid: MapGenContext
var is_moving := false

func _get_tile_at(loc: Vector3) -> Tile:
	return grid.GetTile(int(loc.x), int(loc.z))

func get_grid_position() -> Vector2i:
	var charpos = character.position.floor()
	return Vector2i(charpos.x, charpos.z)

func move():
	if input_direction:
		if not is_moving:
			var next_position = character.position + Vector3(input_direction.x, 0, input_direction.y) * grid_tile_size
			DebugHud.update_positions(character.position, next_position, get_grid_position())
			if _get_tile_at(next_position).ID != 1:
				#print("will collide, returning")
				return
			is_moving = true
			var tween = create_tween()
			tween.tween_property(character, "position", next_position, tween_duration)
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

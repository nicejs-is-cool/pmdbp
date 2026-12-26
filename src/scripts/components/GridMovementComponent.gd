class_name GridMovementComponent extends MovementComponent

@export var grid_tile_size: float = 1.0
@export var gravity_raycast: RayCast3D

var is_moving := false

func move():
	if input_direction:
		if not is_moving:
			is_moving = true
			var tween = create_tween()
			tween.tween_property(character, "position", character.position + Vector3(input_direction.x, 0, input_direction.y) * grid_tile_size, 0.35)
			tween.tween_callback(move_false)

func move_false(): is_moving = false

func tick(delta: float) -> void:
	if gravity_raycast and gravity_enabled:
		var collider := gravity_raycast.get_collider()
		if collider == null:
			character.position += character.get_gravity() * delta
	move()

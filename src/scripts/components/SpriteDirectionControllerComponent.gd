class_name SpriteDirectionControllerComponent extends Component

signal direction_changed(old_dir: SpriteCollab.SpriteDirection, new_dir: SpriteCollab.SpriteDirection)

@export var sprite: Sprite3D # later change this to a node path so we can support sprite2d too
@export var directions: RotationSpace
var input_direction: Vector2
var current_direction: SpriteCollab.SpriteDirection = SpriteCollab.SpriteDirection.NORTH

func tick(): # note: ticking should probably be done on a timer, since diagonals can end up not getting stored properly
	if input_direction == Vector2.ZERO: return
	var point: RotationSpacePoint = directions.get_point_at_angle(input_direction.angle())
	#print("input is: ", rad_to_deg(input_direction.angle()) ,"° setting point: ", rad_to_deg(point.angle), "°")
	if point == null: return
	sprite.frame_coords.y = point.sprite_index
	if current_direction != point.sprite_index:
		direction_changed.emit(current_direction, point.sprite_index)
		current_direction = point.sprite_index

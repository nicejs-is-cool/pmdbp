class_name SpriteDirectionControllerComponent extends Component

@export var sprite: Sprite3D # later change this to a node path so we can support sprite2d too
@export var directions: RotationSpace
var input_direction: Vector2

func tick(): # note: ticking should probably be done on a timer, since diagonals can end up not getting stored properly
	if input_direction == Vector2.ZERO: return
	var point: RotationSpacePoint = directions.get_point_at_angle(input_direction.angle())
	print("input is: ", rad_to_deg(input_direction.angle()) ,"° setting point: ", rad_to_deg(point.angle), "°")
	if point == null: return
	sprite.frame_coords.y = point.sprite_index

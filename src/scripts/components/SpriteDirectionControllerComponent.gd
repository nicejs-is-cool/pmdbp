class_name SpriteDirectionControllerComponent extends Component

@export var sprite: Sprite3D # later change this to a node path so we can support sprite2d too
@export var directions: RotationSpace
var input_direction: Vector2

func tick():
	var point: RotationSpacePoint = directions.get_point_at_angle(input_direction.angle())
	sprite.frame_coords.y = point.sprite_index

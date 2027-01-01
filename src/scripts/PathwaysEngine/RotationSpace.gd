class_name RotationSpace extends Resource

@export var points: Array[RotationSpacePoint]
## Angle must be in RADIANS.
func get_point_at_angle(angle: float) -> RotationSpacePoint:
	if points.size() == 0: return null
	var closest_point: RotationSpacePoint = points[0]
	var smallest_diff: float = absf(angle_difference(angle, closest_point.angle))
	for point in points:
		var current_diff: float = absf(angle_difference(angle, point.angle))
		if current_diff < smallest_diff:
			smallest_diff = current_diff
			closest_point = point
	return closest_point

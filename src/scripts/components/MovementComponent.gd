class_name MovementComponent extends Component

@export var SPEED: float = 5.0
@export var character: CharacterBody3D
@export var gravity_enabled := true

var input_direction := Vector2.ZERO

func tick(delta: float) -> void:
	var direction := (character.transform.basis * Vector3(input_direction.x, 0, input_direction.y)).normalized()
	if not character.is_on_floor():
		if gravity_enabled: character.velocity += character.get_gravity() * delta
	if direction:
		character.velocity.x = direction.x * SPEED
		character.velocity.z = direction.z * SPEED
	else:
		character.velocity.x = move_toward(character.velocity.x, 0, SPEED)
		character.velocity.z = move_toward(character.velocity.z, 0, SPEED)
	character.move_and_slide()

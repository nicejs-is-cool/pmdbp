class_name HealthComponent extends Component

signal dead
signal damage_taken

@export var health: int = 20
@export var max_health: int = 20
@export var clamp_range: bool = true
var is_dead: bool = false

func damage(value: int) -> void:
	if clamp_range:
		health = clampi(health-value, 0, max_health)
	else:
		health -= value
	damage_taken.emit(value)
	if health <= 0:
		is_dead = true
		dead.emit()

func kill() -> void:
	health = 0
	is_dead = true
	dead.emit()

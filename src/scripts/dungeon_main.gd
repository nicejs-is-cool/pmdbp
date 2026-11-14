extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#$Actor/GridMovementComponent.update_position()
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("debug1"):
		$DungeonMesh.Generate()


func _on_dungeon_mesh_generated() -> void:
	var pos: Vector2 = $DungeonMesh.GetEntranceGridPosition()
	$Player.position = Vector3(pos.x+0.5, 2, pos.y+0.5)
	var epos: Vector2 = $DungeonMesh.GetExitGridPosition()
	print("exit pos: ", epos)
	$DungeonExit.position = Vector3(epos.x+0.5, 1, epos.y+0.5)


func _on_dungeon_exit_exit_entered(body: Node3D) -> void:
	$DungeonMesh.Generate()

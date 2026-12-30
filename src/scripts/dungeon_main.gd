extends Node

var enemy_scene = preload("res://src/scenes/enemy.tscn")
@onready var player: Player = $Player
@onready var dungeon_mesh = $DungeonMesh
var grid_tile_size := 2.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#$Actor/GridMovementComponent.update_position()
	PathwaysGlobals.local_player = player
	dungeon_mesh.Generate()
	#PathwaysGlobals.set_dungeon_context(dungeon_mesh.Context)
	PathwaysGlobals.get_dungeon_manager().set_current(dungeon_mesh.Context)
	var enemies = dungeon_mesh.Context.Map.GetEnemies()
	for enemy in enemies:
		print(enemy.ID, enemy.GetLocVector())
		spawn_enemy(enemy.ID, enemy.GetLocVector())

func spawn_enemy(id: int, loc: Vector2):
	var enemy: Actor = enemy_scene.instantiate()
	enemy.position = Vector3((loc.x+0.5)*grid_tile_size, 0.53, (loc.y+0.5)*grid_tile_size)
	enemy.spawn_monster_id = id # need to do this AFTER they're ready somehow
	add_child(enemy)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("debug1"):
		$DungeonMesh.Generate()

func _on_dungeon_mesh_generated() -> void:
	var pos: Vector2 = $DungeonMesh.GetEntranceGridPosition()
	$Player.position = Vector3((pos.x+0.5)*grid_tile_size, 2, (pos.y+0.5)*grid_tile_size)
	var epos: Vector2 = $DungeonMesh.GetExitGridPosition()
	print("exit pos: ", epos)
	$DungeonExit.position = Vector3((epos.x+0.5)*grid_tile_size, 1, (epos.y+0.5)*grid_tile_size)


func _on_dungeon_exit_exit_entered(body: Node3D) -> void:
	$DungeonMesh.Generate()

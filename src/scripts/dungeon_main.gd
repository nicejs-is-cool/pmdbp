extends Node

var enemy_scene = preload("res://src/scenes/enemy.tscn")
@onready var player: Player = $Player
@onready var dungeon_mesh = $DungeonMesh
@onready var enemies_node = $Enemies
var grid_tile_size := 1.0
var grid_utils: MapGridMovementUtils
var astar_grid: AStarGrid2D

func can_move_to(_current_position: Vector2i, next_position: Vector2i) -> bool:
	return DungeonManager.GetContext().GetTile(next_position.x, next_position.y).ID == 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#$Actor/GridMovementComponent.update_position()
	PathwaysGlobals.local_player = player
	dungeon_mesh.CellSize = grid_tile_size
	dungeon_mesh.Generate()
	#PathwaysGlobals.set_dungeon_context(dungeon_mesh.Context)
	#PathwaysGlobals.get_dungeon_manager().set_current(dungeon_mesh.Context)


func setup_player():
	grid_utils.TileSize = grid_tile_size
	grid_utils.Offset = Vector2(0.5, 0.5)
	if player.movement_component is GridMovementComponent: # this feels like a terrible idea but i cant think of anything else
		var mv_component = player.movement_component as GridMovementComponent
		mv_component.grid_utils = grid_utils

func spawn_enemy(id: int, loc: Vector2):
	var enemy: Enemy = enemy_scene.instantiate()
	enemy.position = grid_utils.To3DPosition(Vector2i(loc), 0.53)#Vector3((loc.x+0.5)*grid_tile_size, 0.53, (loc.y+0.5)*grid_tile_size)
	enemy.spawn_monster_id = id # need to do this AFTER they're ready somehow
	enemy.grid_utils = grid_utils
	var enPath = astar_grid.get_id_path(Vector2i(loc), grid_utils.To2DPosition(player.position))
	print("enemy path = ", enPath)
	enemy.update_path(enPath)
	enemies_node.add_child(enemy)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#dungeon_mesh.Generate()
	pass

func setup_astar() -> void:
	astar_grid = AStarGrid2D.new()
	var map = DungeonManager.GetMap()
	var ctx: MapGenContext = DungeonManager.GetContext()
	astar_grid.region = Rect2i(0, 0, map.Width, map.Height)
	astar_grid.update()
	for y in range(map.Height):
		for x in range(map.Width):
			var map_point = ctx.GetTile(x, y)
			if map_point.ID != 1:
				astar_grid.set_point_solid(Vector2i(x, y), true)
	#astar_grid.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_NEVER
	#astar_grid.update() # is doing it twice even necessary?


func _on_dungeon_mesh_generated() -> void:
	grid_utils = DungeonManager.GetGridMovementUtils()
	var pos: Vector2 = $DungeonMesh.GetEntranceGridPosition()
	$Player.position = Vector3((pos.x+0.5)*grid_tile_size, 2, (pos.y+0.5)*grid_tile_size)
	var epos: Vector2 = $DungeonMesh.GetExitGridPosition()
	print("exit pos: ", epos)
	$DungeonExit.position = Vector3((epos.x+0.5)*grid_tile_size, 1, (epos.y+0.5)*grid_tile_size)
	setup_player()
	setup_astar()
	for n in enemies_node.get_children():
		enemies_node.remove_child(n)
		n.queue_free() # https://www.reddit.com/r/godot/comments/9qmjfj/comment/njaoupr/
	var enemies = DungeonManager.GetMap().GetEnemies()
	for enemy in enemies:
		print(enemy.ID, enemy.GetLocVector())
		spawn_enemy(enemy.ID, enemy.GetLocVector())
		#break


func _on_dungeon_exit_exit_entered(body: Node3D) -> void:
	dungeon_mesh.Generate()


func _on_player_moved() -> void:
	for enemy: Enemy in enemies_node.get_children():
		var enPath = astar_grid.get_id_path(grid_utils.To2DPosition(enemy.position), grid_utils.To2DPosition(player.position))
		#print("enemy path = ", enPath)
		enemy.update_path(enPath)


func _on_tick_timer_timeout() -> void:
	for enemy: Enemy in enemies_node.get_children(): enemy.force_tick(get_process_delta_time())

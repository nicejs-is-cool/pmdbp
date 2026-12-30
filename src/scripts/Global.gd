extends Node

var local_player: Player
var local_dungeon_context: MapGenContext

signal dungeon_context_created

func set_dungeon_context(context: MapGenContext) -> void:
	local_dungeon_context = context
	dungeon_context_created.emit()

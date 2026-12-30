class_name PWE_DungeonManager

var _map_ctx: MapGenContext

func get_current() -> MapGenContext:
    return _map_ctx

func set_current(mapGC: MapGenContext) -> void:
    _map_ctx = mapGC
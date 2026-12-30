using Godot;
using RogueElements;

namespace PathwaysEngine.Dungeon {
    [GlobalClass]
    public partial class MapGridMovementUtils : GodotObject
    {
        public MapGenContext MapContext { get; set; }
        public Vector2 Offset { get; set; }
        public float YPosition { get; set; }
        public float TileSize { get; set; }

        public MapGridMovementUtils(MapGenContext mapCtx)
        {
            this.MapContext = mapCtx;
        }
        public MapGridMovementUtils()
        {

        }
        public static Vector2 LocToVec(Loc loc)
        {
            return new Vector2(loc.X, loc.Y);
        }
        public static Vector2 LocToVec2i(Loc loc)
        {
            return new Vector2I(loc.X, loc.Y);
        }

        public static Loc VecToLoc(Vector2 vec2)
        {
            return new Loc((int)vec2.X, (int)vec2.Y);
        }
        public static Loc VecToLoc(Vector2I vec2)
        {
            return new Loc(vec2.X, vec2.Y);
        }
        public bool CanMoveToTile(Vector2 pos)
        {
            var tile = MapContext.GetTile(VecToLoc(pos)) as Tile;
            if (tile is null) return false;
            return tile.ID == TileType.ROOM;
        }
        public Vector3 To3DPosition(Vector2I pos)
        {
            return new Vector3(
                pos.X + Offset.X,
                YPosition,
                pos.Y + Offset.Y
            ) * TileSize;
        }
        public Vector2I To2DPosition(Vector3 pos)
        {
            /*return new Vector2I(
                (int)((pos.X - Offset.X) / TileSize),
                (int)((pos.Z - Offset.Y) / TileSize)
            );*/
            // todo: consider the offset properly
            Vector3 flooredPos = (pos / TileSize).Floor();
            return new Vector2I(
                (int)flooredPos.X,
                (int)flooredPos.Z
            );
        }
    }
}

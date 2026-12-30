using Godot;

namespace PathwaysEngine.Dungeon
{
    public partial class DungeonContext : GodotObject
    {
        public MapGenContext MapGenContext { get; set; }
        public Map Map { get; set; }
        public DungeonContext(MapGenContext genContext, Map map)
        {
            this.MapGenContext = genContext;
            this.Map = map;
        }
        public DungeonContext(MapGenContext genContext)
        {
            this.MapGenContext = genContext;
            this.Map = genContext.Map;
        }
    }
}

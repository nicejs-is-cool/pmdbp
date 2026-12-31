using Godot;
using RogueElements;

namespace PathwaysEngine.Dungeon
{
    public partial class DungeonManager : Node
    {
        public static DungeonManager Instance { get; private set; }
        private IDungeonBuilder currentBuilder { get; set; }
        private MapGenContext context { get; set; }
        [Signal]
        public delegate void GeneratedEventHandler();
        public DungeonManager()
        {
            this.currentBuilder = new TestDungeonBuilder();
        }
        public override void _Ready()
        {
            Instance = this;
        }
        public void Generate(ulong seed)
        {
            MapGen<MapGenContext> layout = this.currentBuilder.BuildLayout();
            context = layout.GenMap(seed);
            EmitSignal(SignalName.Generated);
        }
        public bool IsMapReady() => context is not null;
        public MapGenContext GetContext() => context;
        public Map GetMap() => context.Map;
        public bool DiscardMap()
        {
            if (context is null) return false;
            context = null;
            return true;
        }
        public MapGridMovementUtils GetGridMovementUtils() => new MapGridMovementUtils(GetContext());
    }
}

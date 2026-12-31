using RogueElements;

namespace PathwaysEngine.Dungeon
{
    public interface IDungeonBuilder
    {
        MapGen<MapGenContext> BuildLayout();
    }
}
using Godot;
using RogueElements;

namespace PathwaysEngine.Dungeon
{
	[GlobalClass]
	public partial class Tile : GodotObject, ITile
	{
		public TileType ID { get; set; }
		public Tile()
		{
			this.ID = TileType.ROOM;
		}
		public Tile(TileType ID)
		{
			this.ID = ID;
		}
		public Tile(Tile other)
		{
			this.ID = other.ID;
		}
		public bool TileEquivalent(ITile other)
		{
			if (other is not Tile tile) return false;
			return tile.ID == ID;
		}
		public ITile Copy()
		{
			return new Tile(this.ID);
		}
	}
}

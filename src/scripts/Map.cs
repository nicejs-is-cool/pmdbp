using System.Collections.Generic;
using RogueElements;
// code taken from rogue elements
namespace BPE
{
    public class Tile : ITile
    {
        public Tile()
        {
            this.ID = BaseMap.WALL_TERRAIN_ID;
        }

        public Tile(int id)
        {
            this.ID = id;
        }

        protected Tile(Tile other)
        {
            this.ID = other.ID;
        }

        public int ID { get; set; }

        public ITile Copy() => new Tile(this);

        public bool TileEquivalent(ITile other)
        {
            if (!(other is Tile tile))
                return false;
            return tile.ID == this.ID;
        }
    }
    public abstract class BaseMap
    {
        public const int WALL_TERRAIN_ID = 0;
        public const int ROOM_TERRAIN_ID = 1;
        public const int WATER_TERRAIN_ID = 2;

        public ReRandom Rand { get; set; }

        public Tile[][] Tiles { get; set; }

        public int Width => this.Tiles.Length;

        public int Height => this.Tiles[0].Length;

        public void InitializeTiles(int width, int height)
        {
            this.Tiles = new Tile[width][];
            for (int ii = 0; ii < width; ii++)
            {
                this.Tiles[ii] = new Tile[height];
                for (int jj = 0; jj < height; jj++)
                    this.Tiles[ii][jj] = new Tile();
            }
        }
    }
    public class Map : BaseMap
    {
        public Map()
        {
            this.GenEntrances = new List<StairsUp>();
            this.GenExits = new List<StairsDown>();
        }

        public List<StairsUp> GenEntrances { get; set; }

        public List<StairsDown> GenExits { get; set; }
    }
}

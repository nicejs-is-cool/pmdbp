using System.Collections.Generic;
using Godot;
using RogueElements;

namespace BPE
{
    public partial class Map : GodotObject
    {
        
        public ReRandom Rand { get; set; }
        public Tile[][] Tiles { get; set; }
        public int Width => this.Tiles.Length;
        public int Height => this.Tiles[0].Length;
        public List<StairsUp> GenEntrances { get; set; }
        public List<StairsDown> GenExits { get; set; }
        public Map()
        {
            this.GenEntrances = new List<StairsUp>();
            this.GenExits = new List<StairsDown>();
        }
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
}
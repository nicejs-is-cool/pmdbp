using System.Collections.Generic;
using Godot;
using Godot.Collections;
using RogueElements;

namespace PathwaysEngine.Dungeon
{
    public partial class Map : GodotObject
    {

        public ReRandom Rand { get; set; }
        public Tile[][] Tiles { get; set; }
        public int Width => this.Tiles.Length;
        public int Height => this.Tiles[0].Length;
        public List<StairsUp> GenEntrances { get; set; }
        public List<StairsDown> GenExits { get; set; }
        public List<Enemy> Enemies { get; set; }
        public Map()
        {
            this.GenEntrances = new List<StairsUp>();
            this.GenExits = new List<StairsDown>();
            this.Enemies = new List<Enemy>();
        }
        public Array<Enemy> GetEnemies()
        {
            var gdArr = new Array<Enemy>();
            foreach (Enemy enemy in this.Enemies) {
                //GD.Print($"Enemy id={enemy.ID} at {enemy.location.X}, {enemy.location.Y}");
                gdArr.Add(enemy);
            }
            return gdArr;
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

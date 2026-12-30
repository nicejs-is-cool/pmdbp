using RogueElements;
using Godot;
using System;
using System.Collections.Generic;

namespace PathwaysEngine.Dungeon
{
    [GlobalClass]
    public partial class MapGenContext : GodotObject, ITiledGenContext,
        IFloorPlanGenContext, IRoomGridGenContext, IViewPlaceableGenContext<StairsUp>, IViewPlaceableGenContext<StairsDown>,
        IPlaceableGenContext<Enemy>
    {
        public MapGenContext()
        {
            this.Map = new Map();
        }
        public Map Map { get; set; }

        public ITile RoomTerrain => new Tile(TileType.ROOM);

        public ITile WallTerrain => new Tile(TileType.WALL);

        public bool TilesInitialized => this.Map.Tiles != null;

        public int Width => this.Map.Width;

        public int Height => this.Map.Height;

        public bool Wrap => false;

        public IRandom Rand => this.Map.Rand;

        public ITile GetTile(Loc loc) => this.Map.Tiles[loc.X][loc.Y];
        public Tile GetTile(int x, int y) => this.Map.Tiles[x][y];

        public bool TrySetTile(Loc loc, ITile tile)
        {
            if (!this.CanSetTile(loc, tile))
                return false;
            this.Map.Tiles[loc.X][loc.Y] = (Tile)tile;
            return true;
        }

        public void SetTile(Loc loc, ITile tile)
        {
            if (!this.TrySetTile(loc, tile))
                throw new InvalidOperationException("Can't place tile!");
        }

        public void InitSeed(ulong seed)
        {
            this.Map.Rand = new ReRandom(seed);
        }

        bool ITiledGenContext.TileBlocked(Loc loc)
        {
            return this.Map.Tiles[loc.X][loc.Y].ID == TileType.WALL;
        }

        bool ITiledGenContext.TileBlocked(Loc loc, bool diagonal)
        {
            return this.Map.Tiles[loc.X][loc.Y].ID == TileType.WALL;
        }

        public virtual void CreateNew(int width, int height, bool wrap = false)
        {
            this.Map.InitializeTiles(width, height);
        }

        public virtual void FinishGen()
        {
        }
        protected delegate List<Loc> GetOpen(Rect rect);

        public FloorPlan RoomPlan { get; private set; }

        public GridPlan GridPlan { get; private set; }

        public List<StairsUp> GenEntrances => this.Map.GenEntrances;

        public List<StairsDown> GenExits => this.Map.GenExits;

        int IViewPlaceableGenContext<StairsUp>.Count => this.GenEntrances.Count;

        int IViewPlaceableGenContext<StairsDown>.Count => this.GenExits.Count;

        public int Count => throw new NotImplementedException();

        public bool CanSetTile(Loc loc, ITile tile)
        {
            for (int ii = 0; ii < this.GenEntrances.Count; ii++)
            {
                if (this.GenEntrances[ii].Loc == loc)
                    return false;
            }

            for (int ii = 0; ii < this.GenExits.Count; ii++)
            {
                if (this.GenExits[ii].Loc == loc)
                    return false;
            }

            return true;
        }

        public void InitPlan(FloorPlan plan)
        {
            this.RoomPlan = plan;
        }

        public void InitGrid(GridPlan plan)
        {
            this.GridPlan = plan;
        }

        List<Loc> IPlaceableGenContext<StairsUp>.GetAllFreeTiles() => this.GetAllFreeTiles(this.GetOpenTiles);

        List<Loc> IPlaceableGenContext<StairsDown>.GetAllFreeTiles() => this.GetAllFreeTiles(this.GetOpenTiles);

        List<Loc> IPlaceableGenContext<StairsUp>.GetFreeTiles(Rect rect) => this.GetOpenTiles(rect);

        List<Loc> IPlaceableGenContext<StairsDown>.GetFreeTiles(Rect rect) => this.GetOpenTiles(rect);

        bool IPlaceableGenContext<StairsUp>.CanPlaceItem(Loc loc) => !this.IsTileOccupied(loc);

        bool IPlaceableGenContext<StairsDown>.CanPlaceItem(Loc loc) => !this.IsTileOccupied(loc);

        void IPlaceableGenContext<StairsUp>.PlaceItem(Loc loc, StairsUp item)
        {
            var stairs = (StairsUp)item.Copy();
            stairs.Loc = loc;
            this.GenEntrances.Add(stairs);
        }

        void IPlaceableGenContext<StairsDown>.PlaceItem(Loc loc, StairsDown item)
        {
            var stairs = (StairsDown)item.Copy();
            stairs.Loc = loc;
            this.GenExits.Add(stairs);
        }

        StairsUp IViewPlaceableGenContext<StairsUp>.GetItem(int index) => this.GenEntrances[index];

        Loc IViewPlaceableGenContext<StairsUp>.GetLoc(int index) => this.GenEntrances[index].Loc;

        StairsDown IViewPlaceableGenContext<StairsDown>.GetItem(int index) => this.GenExits[index];

        Loc IViewPlaceableGenContext<StairsDown>.GetLoc(int index) => this.GenExits[index].Loc;

        protected virtual List<Loc> GetAllFreeTiles(GetOpen func)
        {
            return func?.Invoke(new Rect(0, 0, this.Width, this.Height));
        }

        protected List<Loc> GetOpenTiles(Rect rect)
        {
            bool CheckOp(Loc loc) => !this.IsTileOccupied(loc);

            return Grid.FindTilesInBox(rect.Start, rect.Size, CheckOp);
        }

        private bool IsTileOccupied(Loc loc) => this.Map.Tiles[loc.X][loc.Y].ID != TileType.ROOM;

        List<Loc> IPlaceableGenContext<Enemy>.GetAllFreeTiles() => this.GetAllFreeTiles(this.GetOpenTiles);
        List<Loc> IPlaceableGenContext<Enemy>.GetFreeTiles(Rect rect) => this.GetOpenTiles(rect);
        bool IPlaceableGenContext<Enemy>.CanPlaceItem(Loc loc) => !this.IsTileOccupied(loc);

        void IPlaceableGenContext<Enemy>.PlaceItem(Loc loc, Enemy item)
        {
            Enemy enemy = new Enemy(item.ID, loc);
            this.Map.Enemies.Add(enemy);
        }
    }
}

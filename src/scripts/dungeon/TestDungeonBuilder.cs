using RogueElements;

namespace PathwaysEngine.Dungeon
{
    public class TestDungeonBuilder : IDungeonBuilder
    {
        public MapGen<MapGenContext> BuildLayout()
		{
			var layout = new MapGen<MapGenContext>();
			var startGen = new InitGridPlanStep<MapGenContext>(1)
			{
				CellX = 3,
				CellY = 2,
				CellWidth = 9,
				CellHeight = 9,
			};
			layout.GenSteps.Add(-4, startGen);
			var path = new GridPathBranch<MapGenContext>
			{
				RoomRatio = new RandRange(70),
				BranchRatio = new RandRange(0, 50),
			};

			var genericRooms = new SpawnList<RoomGen<MapGenContext>>
			{
				{ new RoomGenSquare<MapGenContext>(new RandRange(4, 8), new RandRange(4, 8)), 10 },
				{ new RoomGenRound<MapGenContext>(new RandRange(5, 9), new RandRange(5, 9)), 10 }
			};
			path.GenericRooms = genericRooms;

			var genericHalls = new SpawnList<PermissiveRoomGen<MapGenContext>>
			{
				{ new RoomGenAngledHall<MapGenContext>(50), 10 },
			};
			path.GenericHalls = genericHalls;
			layout.GenSteps.Add(-4, path);

			// Output the rooms into a FloorPlan
			layout.GenSteps.Add(-2, new DrawGridToFloorStep<MapGenContext>());

			// Draw the rooms of the FloorPlan onto the tiled map, with 1 TILE padded on each side
			layout.GenSteps.Add(0, new DrawFloorToTileStep<MapGenContext>(1));
			layout.GenSteps.Add(2, new FloorStairsStep<MapGenContext, StairsUp, StairsDown>(0, new StairsUp(), new StairsDown()));
			var enemySpawns = new SpawnList<Enemy>
			{
				{ new Enemy(1), 20 },
				{ new Enemy(1), 20 },
			};
			RandomSpawnStep<MapGenContext, Enemy> enemyPlacements = new RandomSpawnStep<MapGenContext, Enemy>(
				new PickerSpawner<MapGenContext, Enemy>(new LoopedRand<Enemy>(enemySpawns, new RandRange(10, 19)))
			);
			layout.GenSteps.Add(6, enemyPlacements);
			return layout;
		}
    }
}
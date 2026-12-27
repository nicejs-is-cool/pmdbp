using Godot;
using RogueElements;

namespace BPE
{
    public partial class Enemy : GodotObject, ISpawnable
    {
        public int ID { get; set; }
        public Loc location { get; set; }
        
        public Enemy()
        {
            
        }
        public Enemy(int id)
        {
            this.ID = id;
        }
        public Enemy(int id, Loc loc)
        {
            this.ID = id;
            this.location = loc;
        }
        protected Enemy(Enemy other) : this(other.ID, other.location)
        {
            
        }
        public Vector2 GetLocVector() => new Vector2(location.X, location.Y);

        public ISpawnable Copy() => new Enemy(this);
    }
}
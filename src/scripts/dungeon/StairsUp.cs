using RogueElements;

namespace BPE
{
    public class StairsUp : Stairs, IEntrance
    {
        public StairsUp()
            : base()
        {
        }

        protected StairsUp(StairsUp other)
            : base(other)
        {
        }

        public override ISpawnable Copy() => new StairsUp(this);
    }
}
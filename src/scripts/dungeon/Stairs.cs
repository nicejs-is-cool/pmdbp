using System;
using System.Collections.Generic;
using RogueElements;
// code taken from rogue elements
namespace PathwaysEngine.Dungeon
{
    public abstract class Stairs : ISpawnable
    {
        protected Stairs()
        {
        }

        protected Stairs(Stairs other)
        {
            this.Loc = other.Loc;
        }

        public Loc Loc { get; set; }

        public abstract ISpawnable Copy();
    }
}

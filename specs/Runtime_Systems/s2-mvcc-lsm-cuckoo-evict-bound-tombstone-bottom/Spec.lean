namespace Autoprize

def PCuckooEvictBound8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PCuckooEvictBound8DropTombstone lvl maxLvl = false

end Autoprize

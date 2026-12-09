namespace Autoprize

def PCacheLruCap8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PCacheLruCap8DropTombstone lvl maxLvl = false

end Autoprize

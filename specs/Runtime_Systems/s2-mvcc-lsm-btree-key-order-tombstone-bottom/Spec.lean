namespace Autoprize

def PBtreeKeyOrder8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PBtreeKeyOrder8DropTombstone lvl maxLvl = false

end Autoprize

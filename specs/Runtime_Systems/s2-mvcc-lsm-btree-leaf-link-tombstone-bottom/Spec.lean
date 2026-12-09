namespace Autoprize

def PBtreeLeafLink8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PBtreeLeafLink8DropTombstone lvl maxLvl = false

end Autoprize

namespace Autoprize

def PBtreeSplitBal8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PBtreeSplitBal8DropTombstone lvl maxLvl = false

end Autoprize

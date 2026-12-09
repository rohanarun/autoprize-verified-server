namespace Autoprize

def PBtreeLatchCrab8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PBtreeLatchCrab8DropTombstone lvl maxLvl = false

end Autoprize

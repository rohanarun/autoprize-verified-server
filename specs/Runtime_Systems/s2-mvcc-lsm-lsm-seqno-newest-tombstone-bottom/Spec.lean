namespace Autoprize

def PLsmSeqnoNewest8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PLsmSeqnoNewest8DropTombstone lvl maxLvl = false

end Autoprize

namespace Autoprize

def PBloomNoFalseNeg8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PBloomNoFalseNeg8DropTombstone lvl maxLvl = false

end Autoprize

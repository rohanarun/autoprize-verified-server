namespace Autoprize

def PMvccGcHorizon8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PMvccGcHorizon8DropTombstone lvl maxLvl = false

end Autoprize

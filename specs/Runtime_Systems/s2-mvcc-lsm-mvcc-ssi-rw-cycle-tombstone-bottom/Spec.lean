namespace Autoprize

def PMvccSsiRwCycle8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PMvccSsiRwCycle8DropTombstone lvl maxLvl = false

end Autoprize

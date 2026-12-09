namespace Autoprize

def PMvccWwConflict8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PMvccWwConflict8DropTombstone lvl maxLvl = false

end Autoprize

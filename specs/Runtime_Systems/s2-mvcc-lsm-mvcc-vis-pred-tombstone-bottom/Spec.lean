namespace Autoprize

def PMvccVisPred8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PMvccVisPred8DropTombstone lvl maxLvl = false

end Autoprize

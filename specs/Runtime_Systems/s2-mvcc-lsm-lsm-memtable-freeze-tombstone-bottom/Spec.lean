namespace Autoprize

def PLsmMemtableFreeze8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PLsmMemtableFreeze8DropTombstone lvl maxLvl = false

end Autoprize

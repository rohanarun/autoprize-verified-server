namespace Autoprize

def PLsmTombstoneGc8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PLsmTombstoneGc8DropTombstone lvl maxLvl = false

end Autoprize

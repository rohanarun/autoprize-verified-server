namespace Autoprize

def PLsmLevelDisjoint8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PLsmLevelDisjoint8DropTombstone lvl maxLvl = false

end Autoprize

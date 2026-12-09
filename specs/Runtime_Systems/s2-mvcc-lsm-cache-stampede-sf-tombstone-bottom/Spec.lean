namespace Autoprize

def PCacheStampedeSf8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PCacheStampedeSf8DropTombstone lvl maxLvl = false

end Autoprize

namespace Autoprize

def PCacheS3fifoCap8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PCacheS3fifoCap8DropTombstone lvl maxLvl = false

end Autoprize

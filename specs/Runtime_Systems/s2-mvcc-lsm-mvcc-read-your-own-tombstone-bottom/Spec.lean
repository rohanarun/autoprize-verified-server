namespace Autoprize

def PMvccReadYourOwn8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PMvccReadYourOwn8DropTombstone lvl maxLvl = false

end Autoprize

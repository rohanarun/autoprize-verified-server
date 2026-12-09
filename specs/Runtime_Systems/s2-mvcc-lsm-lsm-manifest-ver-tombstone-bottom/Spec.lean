namespace Autoprize

def PLsmManifestVer8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PLsmManifestVer8DropTombstone lvl maxLvl = false

end Autoprize

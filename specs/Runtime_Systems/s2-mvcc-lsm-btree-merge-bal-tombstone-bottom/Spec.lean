namespace Autoprize

def PBtreeMergeBal8DropTombstone (lvl maxLvl : Nat) : Bool := decide (lvl = maxLvl)

def Statement : Prop :=
  ∀ lvl maxLvl : Nat, lvl < maxLvl → PBtreeMergeBal8DropTombstone lvl maxLvl = false

end Autoprize

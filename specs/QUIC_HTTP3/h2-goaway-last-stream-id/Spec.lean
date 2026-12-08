namespace Autoprize

def applyGoAway (cur : Option Nat) (lastId : Nat) : Option Nat :=
  match cur with
  | none => some lastId
  | some c => some (Nat.min c lastId)

def runGoAways (init : Option Nat) (ids : List Nat) : Option Nat :=
  ids.foldl applyGoAway init

def Statement : Prop :=
  ∀ (init : Nat) (ids : List Nat),
    ∃ res, runGoAways (some init) ids = some res ∧
      res <= init ∧ (∀ x, x ∈ ids → res <= x)

end Autoprize

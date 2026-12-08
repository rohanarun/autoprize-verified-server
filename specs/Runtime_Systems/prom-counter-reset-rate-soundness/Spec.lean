namespace Autoprize

def promIncreaseAux : Nat -> List Nat -> Nat
  | _, [] => 0
  | prev, cur :: rest =>
      let delta := if prev ≤ cur then cur - prev else cur
      delta + promIncreaseAux cur rest

def isNonDecr : Nat -> List Nat -> Prop
  | _, [] => True
  | prev, cur :: rest => prev ≤ cur ∧ isNonDecr cur rest

def lastOr (d : Nat) : List Nat -> Nat
  | [] => d
  | x :: xs => lastOr x xs

def Statement : Prop :=
  ∀ (first : Nat) (rest : List Nat),
    isNonDecr first rest ->
    promIncreaseAux first rest = lastOr first rest - first

end Autoprize

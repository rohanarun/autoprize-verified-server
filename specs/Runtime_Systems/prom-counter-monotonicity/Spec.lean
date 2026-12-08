namespace Autoprize

def sumList : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumList xs

def applyInc (init : Nat) (deltas : List Nat) : Nat :=
  deltas.foldl (· + ·) init

def Statement : Prop :=
  ∀ (init : Nat) (deltas : List Nat),
    applyInc init deltas = init + sumList deltas ∧
    init ≤ applyInc init deltas

end Autoprize

namespace Autoprize

def sumNats : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumNats xs

def applyRefills (cap : Nat) : Nat -> List Nat -> Nat
  | cur, [] => cur
  | cur, r :: rs => applyRefills cap (Nat.min cap (cur + r)) rs

def Statement : Prop :=
  ∀ (cap init : Nat) (rs : List Nat),
    init ≤ cap ->
    applyRefills cap init rs = Nat.min cap (init + sumNats rs) ∧
    init ≤ applyRefills cap init rs ∧
    applyRefills cap init rs ≤ cap

end Autoprize

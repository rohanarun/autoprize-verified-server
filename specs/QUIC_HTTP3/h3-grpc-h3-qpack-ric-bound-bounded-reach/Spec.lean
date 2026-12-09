namespace Autoprize

def PH3QpackRicBound3Step (st : Nat) : Nat := if st < 16 then st + 1 else 16

def PH3QpackRicBound3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PH3QpackRicBound3Run n (PH3QpackRicBound3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 16 → PH3QpackRicBound3Run n s = min (s + n) 16

end Autoprize

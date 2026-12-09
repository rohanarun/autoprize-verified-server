namespace Autoprize

def PH3QpackRicBound1Step (st : Nat) : Nat := if st < 16 then st + 1 else 16

def PH3QpackRicBound1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PH3QpackRicBound1Run n (PH3QpackRicBound1Step s)

def Statement : Prop :=
  ∀ n : Nat, PH3QpackRicBound1Run n 16 = 16

end Autoprize

namespace Autoprize

def PH3QpackEncStream3Step (st : Nat) : Nat := if st < 8 then st + 1 else 8

def PH3QpackEncStream3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PH3QpackEncStream3Run n (PH3QpackEncStream3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 8 → PH3QpackEncStream3Run n s = min (s + n) 8

end Autoprize

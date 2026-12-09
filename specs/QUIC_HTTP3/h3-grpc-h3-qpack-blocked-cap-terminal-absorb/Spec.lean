namespace Autoprize

def PH3QpackBlockedCap1Step (st : Nat) : Nat := if st < 10 then st + 1 else 10

def PH3QpackBlockedCap1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PH3QpackBlockedCap1Run n (PH3QpackBlockedCap1Step s)

def Statement : Prop :=
  ∀ n : Nat, PH3QpackBlockedCap1Run n 10 = 10

end Autoprize

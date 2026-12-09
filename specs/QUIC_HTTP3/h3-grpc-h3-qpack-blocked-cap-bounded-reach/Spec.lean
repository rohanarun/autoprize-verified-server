namespace Autoprize

def PH3QpackBlockedCap3Step (st : Nat) : Nat := if st < 10 then st + 1 else 10

def PH3QpackBlockedCap3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PH3QpackBlockedCap3Run n (PH3QpackBlockedCap3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 10 → PH3QpackBlockedCap3Run n s = min (s + n) 10

end Autoprize

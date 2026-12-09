namespace Autoprize

def PH3QpackBlockedCap0Step (st : Nat) : Nat := if st < 10 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PH3QpackBlockedCap0Step st ∧ (st ≤ 10 → PH3QpackBlockedCap0Step st ≤ 10)

end Autoprize

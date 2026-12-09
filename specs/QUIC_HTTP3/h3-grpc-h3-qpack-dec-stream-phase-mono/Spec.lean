namespace Autoprize

def PH3QpackDecStream0Step (st : Nat) : Nat := if st < 8 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PH3QpackDecStream0Step st ∧ (st ≤ 8 → PH3QpackDecStream0Step st ≤ 8)

end Autoprize

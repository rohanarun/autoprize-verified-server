namespace Autoprize

def PH3QpackRicBound0Step (st : Nat) : Nat := if st < 16 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PH3QpackRicBound0Step st ∧ (st ≤ 16 → PH3QpackRicBound0Step st ≤ 16)

end Autoprize

namespace Autoprize

def PH3ControlUni0Step (st : Nat) : Nat := if st < 6 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PH3ControlUni0Step st ∧ (st ≤ 6 → PH3ControlUni0Step st ≤ 6)

end Autoprize

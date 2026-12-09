namespace Autoprize

def PTls13EchGrease0Step (st : Nat) : Nat := if st < 6 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PTls13EchGrease0Step st ∧ (st ≤ 6 → PTls13EchGrease0Step st ≤ 6)

end Autoprize

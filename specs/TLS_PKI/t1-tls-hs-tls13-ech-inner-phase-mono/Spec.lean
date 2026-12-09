namespace Autoprize

def PTls13EchInner0Step (st : Nat) : Nat := if st < 7 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PTls13EchInner0Step st ∧ (st ≤ 7 → PTls13EchInner0Step st ≤ 7)

end Autoprize

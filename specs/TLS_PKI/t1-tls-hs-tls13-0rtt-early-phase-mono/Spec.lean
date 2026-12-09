namespace Autoprize

def PTls130rttEarly0Step (st : Nat) : Nat := if st < 8 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PTls130rttEarly0Step st ∧ (st ≤ 8 → PTls130rttEarly0Step st ≤ 8)

end Autoprize

namespace Autoprize

def PTls13Full1rtt0Step (st : Nat) : Nat := if st < 7 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PTls13Full1rtt0Step st ∧ (st ≤ 7 → PTls13Full1rtt0Step st ≤ 7)

end Autoprize

namespace Autoprize

def PTls13PskOnly0Step (st : Nat) : Nat := if st < 6 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PTls13PskOnly0Step st ∧ (st ≤ 6 → PTls13PskOnly0Step st ≤ 6)

end Autoprize

namespace Autoprize

def PTls13PskDhe0Step (st : Nat) : Nat := if st < 7 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PTls13PskDhe0Step st ∧ (st ≤ 7 → PTls13PskDhe0Step st ≤ 7)

end Autoprize

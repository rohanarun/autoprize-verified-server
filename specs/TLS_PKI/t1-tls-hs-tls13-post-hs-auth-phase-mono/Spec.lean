namespace Autoprize

def PTls13PostHsAuth0Step (st : Nat) : Nat := if st < 6 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PTls13PostHsAuth0Step st ∧ (st ≤ 6 → PTls13PostHsAuth0Step st ≤ 6)

end Autoprize

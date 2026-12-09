namespace Autoprize

def PE2e0rttIdempGet5ServedGen (activeGen reqGen : Nat) : Nat := max activeGen reqGen

def Statement : Prop :=
  ∀ g r : Nat, g ≤ PE2e0rttIdempGet5ServedGen g r ∧ r ≤ PE2e0rttIdempGet5ServedGen g r

end Autoprize

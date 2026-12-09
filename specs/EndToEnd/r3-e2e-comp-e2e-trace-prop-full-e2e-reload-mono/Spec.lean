namespace Autoprize

def PE2eTracePropFull5ServedGen (activeGen reqGen : Nat) : Nat := max activeGen reqGen

def Statement : Prop :=
  ∀ g r : Nat, g ≤ PE2eTracePropFull5ServedGen g r ∧ r ≤ PE2eTracePropFull5ServedGen g r

end Autoprize

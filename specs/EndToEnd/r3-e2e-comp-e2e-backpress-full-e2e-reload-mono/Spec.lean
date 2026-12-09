namespace Autoprize

def PE2eBackpressFull5ServedGen (activeGen reqGen : Nat) : Nat := max activeGen reqGen

def Statement : Prop :=
  ∀ g r : Nat, g ≤ PE2eBackpressFull5ServedGen g r ∧ r ≤ PE2eBackpressFull5ServedGen g r

end Autoprize

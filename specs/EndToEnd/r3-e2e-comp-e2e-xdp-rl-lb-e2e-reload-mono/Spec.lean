namespace Autoprize

def PE2eXdpRlLb5ServedGen (activeGen reqGen : Nat) : Nat := max activeGen reqGen

def Statement : Prop :=
  ∀ g r : Nat, g ≤ PE2eXdpRlLb5ServedGen g r ∧ r ≤ PE2eXdpRlLb5ServedGen g r

end Autoprize

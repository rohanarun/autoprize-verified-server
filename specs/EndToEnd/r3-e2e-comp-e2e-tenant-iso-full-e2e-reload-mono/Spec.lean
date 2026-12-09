namespace Autoprize

def PE2eTenantIsoFull5ServedGen (activeGen reqGen : Nat) : Nat := max activeGen reqGen

def Statement : Prop :=
  ∀ g r : Nat, g ≤ PE2eTenantIsoFull5ServedGen g r ∧ r ≤ PE2eTenantIsoFull5ServedGen g r

end Autoprize

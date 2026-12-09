namespace Autoprize

def PE2eMtlsRbacDb5ServedGen (activeGen reqGen : Nat) : Nat := max activeGen reqGen

def Statement : Prop :=
  ∀ g r : Nat, g ≤ PE2eMtlsRbacDb5ServedGen g r ∧ r ≤ PE2eMtlsRbacDb5ServedGen g r

end Autoprize

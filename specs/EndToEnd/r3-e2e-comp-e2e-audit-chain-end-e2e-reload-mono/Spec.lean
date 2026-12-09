namespace Autoprize

def PE2eAuditChainEnd5ServedGen (activeGen reqGen : Nat) : Nat := max activeGen reqGen

def Statement : Prop :=
  ∀ g r : Nat, g ≤ PE2eAuditChainEnd5ServedGen g r ∧ r ≤ PE2eAuditChainEnd5ServedGen g r

end Autoprize

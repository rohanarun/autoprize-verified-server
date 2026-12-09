namespace Autoprize

def PE2eAcmeCtOcsp5ServedGen (activeGen reqGen : Nat) : Nat := max activeGen reqGen

def Statement : Prop :=
  ∀ g r : Nat, g ≤ PE2eAcmeCtOcsp5ServedGen g r ∧ r ≤ PE2eAcmeCtOcsp5ServedGen g r

end Autoprize

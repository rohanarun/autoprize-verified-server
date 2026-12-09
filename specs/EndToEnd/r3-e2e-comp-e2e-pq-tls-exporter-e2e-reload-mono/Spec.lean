namespace Autoprize

def PE2ePqTlsExporter5ServedGen (activeGen reqGen : Nat) : Nat := max activeGen reqGen

def Statement : Prop :=
  ∀ g r : Nat, g ≤ PE2ePqTlsExporter5ServedGen g r ∧ r ≤ PE2ePqTlsExporter5ServedGen g r

end Autoprize

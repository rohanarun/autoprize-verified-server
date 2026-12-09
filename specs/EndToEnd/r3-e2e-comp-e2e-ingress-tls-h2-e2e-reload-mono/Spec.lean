namespace Autoprize

def PE2eIngressTlsH25ServedGen (activeGen reqGen : Nat) : Nat := max activeGen reqGen

def Statement : Prop :=
  ∀ g r : Nat, g ≤ PE2eIngressTlsH25ServedGen g r ∧ r ≤ PE2eIngressTlsH25ServedGen g r

end Autoprize

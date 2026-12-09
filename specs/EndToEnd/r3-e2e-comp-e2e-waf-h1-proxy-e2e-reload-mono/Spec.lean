namespace Autoprize

def PE2eWafH1Proxy5ServedGen (activeGen reqGen : Nat) : Nat := max activeGen reqGen

def Statement : Prop :=
  ∀ g r : Nat, g ≤ PE2eWafH1Proxy5ServedGen g r ∧ r ≤ PE2eWafH1Proxy5ServedGen g r

end Autoprize

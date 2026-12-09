namespace Autoprize

def PE2eCbRetryIdemp5ServedGen (activeGen reqGen : Nat) : Nat := max activeGen reqGen

def Statement : Prop :=
  ∀ g r : Nat, g ≤ PE2eCbRetryIdemp5ServedGen g r ∧ r ≤ PE2eCbRetryIdemp5ServedGen g r

end Autoprize

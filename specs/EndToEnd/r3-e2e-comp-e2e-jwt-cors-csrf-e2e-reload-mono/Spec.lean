namespace Autoprize

def PE2eJwtCorsCsrf5ServedGen (activeGen reqGen : Nat) : Nat := max activeGen reqGen

def Statement : Prop :=
  ∀ g r : Nat, g ≤ PE2eJwtCorsCsrf5ServedGen g r ∧ r ≤ PE2eJwtCorsCsrf5ServedGen g r

end Autoprize

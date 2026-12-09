namespace Autoprize

def PE2eRekeyZeroDown5ServedGen (activeGen reqGen : Nat) : Nat := max activeGen reqGen

def Statement : Prop :=
  ∀ g r : Nat, g ≤ PE2eRekeyZeroDown5ServedGen g r ∧ r ≤ PE2eRekeyZeroDown5ServedGen g r

end Autoprize

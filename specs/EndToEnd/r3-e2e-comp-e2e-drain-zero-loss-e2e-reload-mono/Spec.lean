namespace Autoprize

def PE2eDrainZeroLoss5ServedGen (activeGen reqGen : Nat) : Nat := max activeGen reqGen

def Statement : Prop :=
  ∀ g r : Nat, g ≤ PE2eDrainZeroLoss5ServedGen g r ∧ r ≤ PE2eDrainZeroLoss5ServedGen g r

end Autoprize

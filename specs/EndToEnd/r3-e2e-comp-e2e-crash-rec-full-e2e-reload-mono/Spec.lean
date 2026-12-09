namespace Autoprize

def PE2eCrashRecFull5ServedGen (activeGen reqGen : Nat) : Nat := max activeGen reqGen

def Statement : Prop :=
  ∀ g r : Nat, g ≤ PE2eCrashRecFull5ServedGen g r ∧ r ≤ PE2eCrashRecFull5ServedGen g r

end Autoprize

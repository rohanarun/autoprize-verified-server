namespace Autoprize

def PQuicInitialAead7CanEncrypt (used chunk cap : Nat) : Bool :=
  decide (used + chunk ≤ cap)

def PQuicInitialAead7Apply (used chunk cap : Nat) : Nat :=
  if PQuicInitialAead7CanEncrypt used chunk cap then used + chunk else used

def Statement : Prop :=
  ∀ used chunk cap : Nat, used ≤ cap →
    PQuicInitialAead7Apply used chunk cap ≤ cap ∧ used ≤ PQuicInitialAead7Apply used chunk cap

end Autoprize

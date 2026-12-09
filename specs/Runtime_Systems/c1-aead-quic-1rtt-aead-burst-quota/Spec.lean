namespace Autoprize

def PQuic1rttAead7CanEncrypt (used chunk cap : Nat) : Bool :=
  decide (used + chunk ≤ cap)

def PQuic1rttAead7Apply (used chunk cap : Nat) : Nat :=
  if PQuic1rttAead7CanEncrypt used chunk cap then used + chunk else used

def Statement : Prop :=
  ∀ used chunk cap : Nat, used ≤ cap →
    PQuic1rttAead7Apply used chunk cap ≤ cap ∧ used ≤ PQuic1rttAead7Apply used chunk cap

end Autoprize

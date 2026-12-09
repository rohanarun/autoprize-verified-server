namespace Autoprize

def PSshChachaAead7CanEncrypt (used chunk cap : Nat) : Bool :=
  decide (used + chunk ≤ cap)

def PSshChachaAead7Apply (used chunk cap : Nat) : Nat :=
  if PSshChachaAead7CanEncrypt used chunk cap then used + chunk else used

def Statement : Prop :=
  ∀ used chunk cap : Nat, used ≤ cap →
    PSshChachaAead7Apply used chunk cap ≤ cap ∧ used ≤ PSshChachaAead7Apply used chunk cap

end Autoprize

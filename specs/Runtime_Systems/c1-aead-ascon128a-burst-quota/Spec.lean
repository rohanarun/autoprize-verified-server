namespace Autoprize

def PAscon128a7CanEncrypt (used chunk cap : Nat) : Bool :=
  decide (used + chunk ≤ cap)

def PAscon128a7Apply (used chunk cap : Nat) : Nat :=
  if PAscon128a7CanEncrypt used chunk cap then used + chunk else used

def Statement : Prop :=
  ∀ used chunk cap : Nat, used ≤ cap →
    PAscon128a7Apply used chunk cap ≤ cap ∧ used ≤ PAscon128a7Apply used chunk cap

end Autoprize

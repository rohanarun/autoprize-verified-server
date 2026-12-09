namespace Autoprize

def PDeoxysIi2567CanEncrypt (used chunk cap : Nat) : Bool :=
  decide (used + chunk ≤ cap)

def PDeoxysIi2567Apply (used chunk cap : Nat) : Nat :=
  if PDeoxysIi2567CanEncrypt used chunk cap then used + chunk else used

def Statement : Prop :=
  ∀ used chunk cap : Nat, used ≤ cap →
    PDeoxysIi2567Apply used chunk cap ≤ cap ∧ used ≤ PDeoxysIi2567Apply used chunk cap

end Autoprize

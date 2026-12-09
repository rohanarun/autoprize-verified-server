namespace Autoprize

def PChacha20Poly13057CanEncrypt (used chunk cap : Nat) : Bool :=
  decide (used + chunk ≤ cap)

def PChacha20Poly13057Apply (used chunk cap : Nat) : Nat :=
  if PChacha20Poly13057CanEncrypt used chunk cap then used + chunk else used

def Statement : Prop :=
  ∀ used chunk cap : Nat, used ≤ cap →
    PChacha20Poly13057Apply used chunk cap ≤ cap ∧ used ≤ PChacha20Poly13057Apply used chunk cap

end Autoprize

namespace Autoprize

def PXchacha20Poly13057CanEncrypt (used chunk cap : Nat) : Bool :=
  decide (used + chunk ≤ cap)

def PXchacha20Poly13057Apply (used chunk cap : Nat) : Nat :=
  if PXchacha20Poly13057CanEncrypt used chunk cap then used + chunk else used

def Statement : Prop :=
  ∀ used chunk cap : Nat, used ≤ cap →
    PXchacha20Poly13057Apply used chunk cap ≤ cap ∧ used ≤ PXchacha20Poly13057Apply used chunk cap

end Autoprize

namespace Autoprize

def PXchacha20Poly13058InRange (base len x : Nat) : Prop := base ≤ x ∧ x < base + len

def Statement : Prop :=
  ∀ base n1 n2 x : Nat,
    PXchacha20Poly13058InRange base n1 x → ¬ PXchacha20Poly13058InRange (base + n1) n2 x

end Autoprize

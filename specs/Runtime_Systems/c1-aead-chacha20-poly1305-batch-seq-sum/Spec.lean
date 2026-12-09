namespace Autoprize

def PChacha20Poly13058InRange (base len x : Nat) : Prop := base ≤ x ∧ x < base + len

def Statement : Prop :=
  ∀ base n1 n2 x : Nat,
    PChacha20Poly13058InRange base n1 x → ¬ PChacha20Poly13058InRange (base + n1) n2 x

end Autoprize

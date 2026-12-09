namespace Autoprize

def PKmEnvelopeAead8InRange (base len x : Nat) : Prop := base ≤ x ∧ x < base + len

def Statement : Prop :=
  ∀ base n1 n2 x : Nat,
    PKmEnvelopeAead8InRange base n1 x → ¬ PKmEnvelopeAead8InRange (base + n1) n2 x

end Autoprize

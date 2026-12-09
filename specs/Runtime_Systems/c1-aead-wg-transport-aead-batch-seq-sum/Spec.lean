namespace Autoprize

def PWgTransportAead8InRange (base len x : Nat) : Prop := base ≤ x ∧ x < base + len

def Statement : Prop :=
  ∀ base n1 n2 x : Nat,
    PWgTransportAead8InRange base n1 x → ¬ PWgTransportAead8InRange (base + n1) n2 x

end Autoprize

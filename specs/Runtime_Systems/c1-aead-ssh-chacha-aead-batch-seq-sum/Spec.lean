namespace Autoprize

def PSshChachaAead8InRange (base len x : Nat) : Prop := base ≤ x ∧ x < base + len

def Statement : Prop :=
  ∀ base n1 n2 x : Nat,
    PSshChachaAead8InRange base n1 x → ¬ PSshChachaAead8InRange (base + n1) n2 x

end Autoprize

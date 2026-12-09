namespace Autoprize

def PAscon128a8InRange (base len x : Nat) : Prop := base ≤ x ∧ x < base + len

def Statement : Prop :=
  ∀ base n1 n2 x : Nat,
    PAscon128a8InRange base n1 x → ¬ PAscon128a8InRange (base + n1) n2 x

end Autoprize

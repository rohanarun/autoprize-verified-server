namespace Autoprize

def PDeoxysIi2568InRange (base len x : Nat) : Prop := base ≤ x ∧ x < base + len

def Statement : Prop :=
  ∀ base n1 n2 x : Nat,
    PDeoxysIi2568InRange base n1 x → ¬ PDeoxysIi2568InRange (base + n1) n2 x

end Autoprize

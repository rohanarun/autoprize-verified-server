namespace Autoprize

def PAegis128l8InRange (base len x : Nat) : Prop := base ≤ x ∧ x < base + len

def Statement : Prop :=
  ∀ base n1 n2 x : Nat,
    PAegis128l8InRange base n1 x → ¬ PAegis128l8InRange (base + n1) n2 x

end Autoprize

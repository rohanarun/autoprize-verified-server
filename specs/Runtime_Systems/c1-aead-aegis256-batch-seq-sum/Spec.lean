namespace Autoprize

def PAegis2568InRange (base len x : Nat) : Prop := base ≤ x ∧ x < base + len

def Statement : Prop :=
  ∀ base n1 n2 x : Nat,
    PAegis2568InRange base n1 x → ¬ PAegis2568InRange (base + n1) n2 x

end Autoprize

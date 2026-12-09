namespace Autoprize

def PAes128Ccm88InRange (base len x : Nat) : Prop := base ≤ x ∧ x < base + len

def Statement : Prop :=
  ∀ base n1 n2 x : Nat,
    PAes128Ccm88InRange base n1 x → ¬ PAes128Ccm88InRange (base + n1) n2 x

end Autoprize

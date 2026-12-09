namespace Autoprize

def POcb3Aes2568InRange (base len x : Nat) : Prop := base ≤ x ∧ x < base + len

def Statement : Prop :=
  ∀ base n1 n2 x : Nat,
    POcb3Aes2568InRange base n1 x → ¬ POcb3Aes2568InRange (base + n1) n2 x

end Autoprize

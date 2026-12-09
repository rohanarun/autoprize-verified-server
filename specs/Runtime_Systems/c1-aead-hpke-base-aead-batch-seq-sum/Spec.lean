namespace Autoprize

def PHpkeBaseAead8InRange (base len x : Nat) : Prop := base ≤ x ∧ x < base + len

def Statement : Prop :=
  ∀ base n1 n2 x : Nat,
    PHpkeBaseAead8InRange base n1 x → ¬ PHpkeBaseAead8InRange (base + n1) n2 x

end Autoprize

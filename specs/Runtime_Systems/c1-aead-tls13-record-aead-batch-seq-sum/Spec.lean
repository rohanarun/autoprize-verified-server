namespace Autoprize

def PTls13RecordAead8InRange (base len x : Nat) : Prop := base ≤ x ∧ x < base + len

def Statement : Prop :=
  ∀ base n1 n2 x : Nat,
    PTls13RecordAead8InRange base n1 x → ¬ PTls13RecordAead8InRange (base + n1) n2 x

end Autoprize

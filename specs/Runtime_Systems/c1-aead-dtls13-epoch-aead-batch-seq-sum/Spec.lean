namespace Autoprize

def PDtls13EpochAead8InRange (base len x : Nat) : Prop := base ≤ x ∧ x < base + len

def Statement : Prop :=
  ∀ base n1 n2 x : Nat,
    PDtls13EpochAead8InRange base n1 x → ¬ PDtls13EpochAead8InRange (base + n1) n2 x

end Autoprize

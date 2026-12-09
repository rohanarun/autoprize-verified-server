namespace Autoprize

def PQuicInitialAead8InRange (base len x : Nat) : Prop := base ≤ x ∧ x < base + len

def Statement : Prop :=
  ∀ base n1 n2 x : Nat,
    PQuicInitialAead8InRange base n1 x → ¬ PQuicInitialAead8InRange (base + n1) n2 x

end Autoprize

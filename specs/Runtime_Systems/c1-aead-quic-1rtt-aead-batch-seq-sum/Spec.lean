namespace Autoprize

def PQuic1rttAead8InRange (base len x : Nat) : Prop := base ≤ x ∧ x < base + len

def Statement : Prop :=
  ∀ base n1 n2 x : Nat,
    PQuic1rttAead8InRange base n1 x → ¬ PQuic1rttAead8InRange (base + n1) n2 x

end Autoprize

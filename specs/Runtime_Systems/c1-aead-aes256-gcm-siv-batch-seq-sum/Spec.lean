namespace Autoprize

def PAes256GcmSiv8InRange (base len x : Nat) : Prop := base ≤ x ∧ x < base + len

def Statement : Prop :=
  ∀ base n1 n2 x : Nat,
    PAes256GcmSiv8InRange base n1 x → ¬ PAes256GcmSiv8InRange (base + n1) n2 x

end Autoprize

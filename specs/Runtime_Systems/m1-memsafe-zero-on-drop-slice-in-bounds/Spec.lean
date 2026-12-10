namespace Autoprize

def Statement : Prop :=
  ∀ base len i : Nat, i < len → base ≤ base + i ∧ base + i < base + len

end Autoprize

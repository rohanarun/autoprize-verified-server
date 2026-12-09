namespace Autoprize

def PWalRingTailWrap4Align (sz : Nat) : Nat := ((sz + 64 - 1) / 64) * 64

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PWalRingTailWrap4Align sz ∧ PWalRingTailWrap4Align sz % 64 = 0

end Autoprize

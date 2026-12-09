namespace Autoprize

def PHealthReadyLatch4Align (sz : Nat) : Nat := ((sz + 1 - 1) / 1) * 1

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PHealthReadyLatch4Align sz ∧ PHealthReadyLatch4Align sz % 1 = 0

end Autoprize

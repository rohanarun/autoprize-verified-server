namespace Autoprize

def PPromCounterMono4Align (sz : Nat) : Nat := ((sz + 1 - 1) / 1) * 1

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PPromCounterMono4Align sz ∧ PPromCounterMono4Align sz % 1 = 0

end Autoprize

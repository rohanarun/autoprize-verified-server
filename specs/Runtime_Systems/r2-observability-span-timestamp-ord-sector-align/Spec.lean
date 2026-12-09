namespace Autoprize

def PSpanTimestampOrd4Align (sz : Nat) : Nat := ((sz + 1 - 1) / 1) * 1

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PSpanTimestampOrd4Align sz ∧ PSpanTimestampOrd4Align sz % 1 = 0

end Autoprize

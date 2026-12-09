namespace Autoprize

def PLogRingDropCnt4Align (sz : Nat) : Nat := ((sz + 16 - 1) / 16) * 16

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PLogRingDropCnt4Align sz ∧ PLogRingDropCnt4Align sz % 16 = 0

end Autoprize

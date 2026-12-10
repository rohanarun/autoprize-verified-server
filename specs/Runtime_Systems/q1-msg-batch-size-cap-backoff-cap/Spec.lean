namespace Autoprize

def PQ1MsgBatchSizeCap6NextDelay (d : Nat) : Nat := min (d * 2) 1048576

def Statement : Prop :=
  ∀ d : Nat, d ≤ 1048576 → d ≤ PQ1MsgBatchSizeCap6NextDelay d ∧ PQ1MsgBatchSizeCap6NextDelay d ≤ 1048576

end Autoprize

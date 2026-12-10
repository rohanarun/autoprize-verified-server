namespace Autoprize

def PQ1MsgPriorityMqAge6NextDelay (d : Nat) : Nat := min (d * 2) 16

def Statement : Prop :=
  ∀ d : Nat, d ≤ 16 → d ≤ PQ1MsgPriorityMqAge6NextDelay d ∧ PQ1MsgPriorityMqAge6NextDelay d ≤ 16

end Autoprize

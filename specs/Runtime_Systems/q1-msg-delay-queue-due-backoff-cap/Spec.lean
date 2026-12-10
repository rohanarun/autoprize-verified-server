namespace Autoprize

def PQ1MsgDelayQueueDue6NextDelay (d : Nat) : Nat := min (d * 2) 3600

def Statement : Prop :=
  ∀ d : Nat, d ≤ 3600 → d ≤ PQ1MsgDelayQueueDue6NextDelay d ∧ PQ1MsgDelayQueueDue6NextDelay d ≤ 3600

end Autoprize

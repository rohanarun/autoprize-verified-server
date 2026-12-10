namespace Autoprize

def PQ1MsgKafkaHwmBound6NextDelay (d : Nat) : Nat := min (d * 2) 1024

def Statement : Prop :=
  ∀ d : Nat, d ≤ 1024 → d ≤ PQ1MsgKafkaHwmBound6NextDelay d ∧ PQ1MsgKafkaHwmBound6NextDelay d ≤ 1024

end Autoprize

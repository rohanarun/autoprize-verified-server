namespace Autoprize

def PQ1MsgKafkaOffsetMono6NextDelay (d : Nat) : Nat := min (d * 2) 1024

def Statement : Prop :=
  ∀ d : Nat, d ≤ 1024 → d ≤ PQ1MsgKafkaOffsetMono6NextDelay d ∧ PQ1MsgKafkaOffsetMono6NextDelay d ≤ 1024

end Autoprize

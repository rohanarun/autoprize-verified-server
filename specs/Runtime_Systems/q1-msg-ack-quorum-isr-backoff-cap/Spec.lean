namespace Autoprize

def PQ1MsgAckQuorumIsr6NextDelay (d : Nat) : Nat := min (d * 2) 5

def Statement : Prop :=
  ∀ d : Nat, d ≤ 5 → d ≤ PQ1MsgAckQuorumIsr6NextDelay d ∧ PQ1MsgAckQuorumIsr6NextDelay d ≤ 5

end Autoprize

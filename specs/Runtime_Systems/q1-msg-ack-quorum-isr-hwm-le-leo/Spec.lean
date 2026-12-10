namespace Autoprize

def PQ1MsgAckQuorumIsr1AdvHwm (hwm cand leo : Nat) : Nat := min (max hwm cand) leo

def Statement : Prop :=
  ∀ h c leo : Nat, h ≤ leo → h ≤ PQ1MsgAckQuorumIsr1AdvHwm h c leo ∧ PQ1MsgAckQuorumIsr1AdvHwm h c leo ≤ leo

end Autoprize

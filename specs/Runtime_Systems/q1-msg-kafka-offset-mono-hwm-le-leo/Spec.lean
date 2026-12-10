namespace Autoprize

def PQ1MsgKafkaOffsetMono1AdvHwm (hwm cand leo : Nat) : Nat := min (max hwm cand) leo

def Statement : Prop :=
  ∀ h c leo : Nat, h ≤ leo → h ≤ PQ1MsgKafkaOffsetMono1AdvHwm h c leo ∧ PQ1MsgKafkaOffsetMono1AdvHwm h c leo ≤ leo

end Autoprize

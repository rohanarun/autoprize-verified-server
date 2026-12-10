namespace Autoprize

def PQ1MsgDlqRetryCap1AdvHwm (hwm cand leo : Nat) : Nat := min (max hwm cand) leo

def Statement : Prop :=
  ∀ h c leo : Nat, h ≤ leo → h ≤ PQ1MsgDlqRetryCap1AdvHwm h c leo ∧ PQ1MsgDlqRetryCap1AdvHwm h c leo ≤ leo

end Autoprize

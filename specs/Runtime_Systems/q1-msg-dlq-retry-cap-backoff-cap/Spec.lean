namespace Autoprize

def PQ1MsgDlqRetryCap6NextDelay (d : Nat) : Nat := min (d * 2) 5

def Statement : Prop :=
  ∀ d : Nat, d ≤ 5 → d ≤ PQ1MsgDlqRetryCap6NextDelay d ∧ PQ1MsgDlqRetryCap6NextDelay d ≤ 5

end Autoprize

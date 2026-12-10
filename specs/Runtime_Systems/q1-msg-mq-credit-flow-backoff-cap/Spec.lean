namespace Autoprize

def PQ1MsgMqCreditFlow6NextDelay (d : Nat) : Nat := min (d * 2) 256

def Statement : Prop :=
  ∀ d : Nat, d ≤ 256 → d ≤ PQ1MsgMqCreditFlow6NextDelay d ∧ PQ1MsgMqCreditFlow6NextDelay d ≤ 256

end Autoprize

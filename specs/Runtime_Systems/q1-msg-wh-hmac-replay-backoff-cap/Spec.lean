namespace Autoprize

def PQ1MsgWhHmacReplay6NextDelay (d : Nat) : Nat := min (d * 2) 300

def Statement : Prop :=
  ∀ d : Nat, d ≤ 300 → d ≤ PQ1MsgWhHmacReplay6NextDelay d ∧ PQ1MsgWhHmacReplay6NextDelay d ≤ 300

end Autoprize

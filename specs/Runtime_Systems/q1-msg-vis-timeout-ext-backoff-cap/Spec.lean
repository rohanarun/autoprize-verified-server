namespace Autoprize

def PQ1MsgVisTimeoutExt6NextDelay (d : Nat) : Nat := min (d * 2) 300

def Statement : Prop :=
  ∀ d : Nat, d ≤ 300 → d ≤ PQ1MsgVisTimeoutExt6NextDelay d ∧ PQ1MsgVisTimeoutExt6NextDelay d ≤ 300

end Autoprize

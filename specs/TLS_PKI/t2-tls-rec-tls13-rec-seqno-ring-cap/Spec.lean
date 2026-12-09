namespace Autoprize

def PTls13RecSeqno4Enqueue (used add : Nat) : Nat :=
  if used + add ≤ 65536 then used + add else used

def Statement : Prop :=
  ∀ used add : Nat, used ≤ 65536 →
    PTls13RecSeqno4Enqueue used add ≤ 65536 ∧ used ≤ PTls13RecSeqno4Enqueue used add

end Autoprize

namespace Autoprize

def computeTimeout (now maxWait nextDeadline : Nat) : Nat :=
  Nat.min maxWait (nextDeadline - now)

def Statement : Prop :=
  ∀ (now maxWait nextDeadline : Nat),
    now ≤ nextDeadline →
    now + computeTimeout now maxWait nextDeadline ≤ nextDeadline ∧
    now + computeTimeout now maxWait nextDeadline ≤ now + maxWait

end Autoprize
namespace Autoprize

def backoff (base maxDelay attempt : Nat) : Nat :=
  Nat.min maxDelay (base * 2 ^ attempt)

def Statement : Prop :=
  ∀ (base maxDelay a1 a2 : Nat),
    a1 ≤ a2 →
    backoff base maxDelay a1 ≤ backoff base maxDelay a2 ∧
    backoff base maxDelay a2 ≤ maxDelay

end Autoprize
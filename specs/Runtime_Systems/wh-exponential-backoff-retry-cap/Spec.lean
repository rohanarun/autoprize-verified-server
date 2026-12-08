namespace Autoprize

def backoffDelay (base maxDelay attempt : Nat) : Nat :=
  Nat.min maxDelay (base * (2 ^ attempt))

def Statement : Prop :=
  ∀ (base maxDelay a1 a2 : Nat),
    a1 ≤ a2 ->
    backoffDelay base maxDelay a1 ≤ backoffDelay base maxDelay a2 ∧
    backoffDelay base maxDelay a2 ≤ maxDelay

end Autoprize

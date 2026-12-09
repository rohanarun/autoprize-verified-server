namespace Autoprize

def PProxyRetryBudget7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PProxyRetryBudget7UpdateGoaway (PProxyRetryBudget7UpdateGoaway c p1) p2 ≤ c ∧
    PProxyRetryBudget7UpdateGoaway (PProxyRetryBudget7UpdateGoaway c p1) p2 ≤ p1 ∧
    PProxyRetryBudget7UpdateGoaway (PProxyRetryBudget7UpdateGoaway c p1) p2 ≤ p2

end Autoprize

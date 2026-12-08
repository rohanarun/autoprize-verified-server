namespace Autoprize

structure RetryBudget where
  budgetPct : Nat
  minConcurrency : Nat
  totalReqs : Nat
  totalRetries : Nat
  deriving DecidableEq, Repr

inductive RetryStep : RetryBudget → RetryBudget → Prop where
  | recordReq (s : RetryBudget) :
      RetryStep s { s with totalReqs := s.totalReqs + 1 }
  | admitRetry (s : RetryBudget)
      (hCap : (s.totalRetries + 1) * 100 ≤ s.totalReqs * s.budgetPct + s.minConcurrency * 100) :
      RetryStep s { s with totalRetries := s.totalRetries + 1 }

inductive RetryReach : RetryBudget → RetryBudget → Prop where
  | refl (s : RetryBudget) : RetryReach s s
  | step {s1 s2 s3 : RetryBudget} : RetryStep s1 s2 → RetryReach s2 s3 → RetryReach s1 s3

def Statement : Prop :=
  ∀ (pct minC : Nat) (s : RetryBudget),
    RetryReach { budgetPct := pct, minConcurrency := minC, totalReqs := 0, totalRetries := 0 } s →
    s.totalRetries * 100 ≤ s.totalReqs * pct + minC * 100

end Autoprize
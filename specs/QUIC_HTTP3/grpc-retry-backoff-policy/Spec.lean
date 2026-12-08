namespace Autoprize

structure RetryPolicy where
  maxAttempts : Nat
  retryableCodes : List Nat
  maxTokens : Nat
  deriving DecidableEq, Repr

def canRetry (pol : RetryPolicy) (committed : Bool) (attempt status tokens : Nat) : Bool :=
  (!committed) &&
  decide (attempt < Nat.min pol.maxAttempts 5) &&
  pol.retryableCodes.contains status &&
  decide (pol.maxTokens < tokens * 2)

def Statement : Prop :=
  (∀ (pol : RetryPolicy) (att st tok : Nat),
    canRetry pol true att st tok = false) ∧
  (∀ (pol : RetryPolicy) (comm : Bool) (att st tok : Nat),
    5 <= att → canRetry pol comm att st tok = false) ∧
  (∀ (pol : RetryPolicy) (comm : Bool) (att st tok : Nat),
    tok * 2 <= pol.maxTokens → canRetry pol comm att st tok = false)

end Autoprize

namespace Autoprize

structure PSloErrorBudget7Stats where
  accepted : Nat
  dropped : Nat

def PSloErrorBudget7Record (s : PSloErrorBudget7Stats) (ok : Bool) : PSloErrorBudget7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PSloErrorBudget7Stats, ∀ ok : Bool,
    (PSloErrorBudget7Record s ok).accepted + (PSloErrorBudget7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

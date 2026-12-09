namespace Autoprize

structure PHealthLiveBudget7Stats where
  accepted : Nat
  dropped : Nat

def PHealthLiveBudget7Record (s : PHealthLiveBudget7Stats) (ok : Bool) : PHealthLiveBudget7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PHealthLiveBudget7Stats, ∀ ok : Bool,
    (PHealthLiveBudget7Record s ok).accepted + (PHealthLiveBudget7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

namespace Autoprize

structure PPromCounterMono7Stats where
  accepted : Nat
  dropped : Nat

def PPromCounterMono7Record (s : PPromCounterMono7Stats) (ok : Bool) : PPromCounterMono7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PPromCounterMono7Stats, ∀ ok : Bool,
    (PPromCounterMono7Record s ok).accepted + (PPromCounterMono7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

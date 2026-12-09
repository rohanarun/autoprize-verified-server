namespace Autoprize

structure PHealthReadyLatch7Stats where
  accepted : Nat
  dropped : Nat

def PHealthReadyLatch7Record (s : PHealthReadyLatch7Stats) (ok : Bool) : PHealthReadyLatch7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PHealthReadyLatch7Stats, ∀ ok : Bool,
    (PHealthReadyLatch7Record s ok).accepted + (PHealthReadyLatch7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

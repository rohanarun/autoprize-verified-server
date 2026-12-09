namespace Autoprize

structure PShutdownDeadline7Stats where
  accepted : Nat
  dropped : Nat

def PShutdownDeadline7Record (s : PShutdownDeadline7Stats) (ok : Bool) : PShutdownDeadline7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PShutdownDeadline7Stats, ∀ ok : Bool,
    (PShutdownDeadline7Record s ok).accepted + (PShutdownDeadline7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

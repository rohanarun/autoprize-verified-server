namespace Autoprize

structure PShutdownInflight7Stats where
  accepted : Nat
  dropped : Nat

def PShutdownInflight7Record (s : PShutdownInflight7Stats) (ok : Bool) : PShutdownInflight7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PShutdownInflight7Stats, ∀ ok : Bool,
    (PShutdownInflight7Record s ok).accepted + (PShutdownInflight7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

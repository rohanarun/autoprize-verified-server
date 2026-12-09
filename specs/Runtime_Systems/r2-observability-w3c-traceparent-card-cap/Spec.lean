namespace Autoprize

structure PW3cTraceparent7Stats where
  accepted : Nat
  dropped : Nat

def PW3cTraceparent7Record (s : PW3cTraceparent7Stats) (ok : Bool) : PW3cTraceparent7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PW3cTraceparent7Stats, ∀ ok : Bool,
    (PW3cTraceparent7Record s ok).accepted + (PW3cTraceparent7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

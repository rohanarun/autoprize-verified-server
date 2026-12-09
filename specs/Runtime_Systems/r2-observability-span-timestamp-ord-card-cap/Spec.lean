namespace Autoprize

structure PSpanTimestampOrd7Stats where
  accepted : Nat
  dropped : Nat

def PSpanTimestampOrd7Record (s : PSpanTimestampOrd7Stats) (ok : Bool) : PSpanTimestampOrd7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PSpanTimestampOrd7Stats, ∀ ok : Bool,
    (PSpanTimestampOrd7Record s ok).accepted + (PSpanTimestampOrd7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

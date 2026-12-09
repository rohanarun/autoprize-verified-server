namespace Autoprize

structure PW3cTracestateCap7Stats where
  accepted : Nat
  dropped : Nat

def PW3cTracestateCap7Record (s : PW3cTracestateCap7Stats) (ok : Bool) : PW3cTracestateCap7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PW3cTracestateCap7Stats, ∀ ok : Bool,
    (PW3cTracestateCap7Record s ok).accepted + (PW3cTracestateCap7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

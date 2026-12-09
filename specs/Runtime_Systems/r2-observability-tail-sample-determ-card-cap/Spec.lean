namespace Autoprize

structure PTailSampleDeterm7Stats where
  accepted : Nat
  dropped : Nat

def PTailSampleDeterm7Record (s : PTailSampleDeterm7Stats) (ok : Bool) : PTailSampleDeterm7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PTailSampleDeterm7Stats, ∀ ok : Bool,
    (PTailSampleDeterm7Record s ok).accepted + (PTailSampleDeterm7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

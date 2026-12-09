namespace Autoprize

structure PSpanDagAcyclic7Stats where
  accepted : Nat
  dropped : Nat

def PSpanDagAcyclic7Record (s : PSpanDagAcyclic7Stats) (ok : Bool) : PSpanDagAcyclic7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PSpanDagAcyclic7Stats, ∀ ok : Bool,
    (PSpanDagAcyclic7Record s ok).accepted + (PSpanDagAcyclic7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

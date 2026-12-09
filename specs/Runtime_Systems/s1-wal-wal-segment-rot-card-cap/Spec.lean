namespace Autoprize

structure PWalSegmentRot7Stats where
  accepted : Nat
  dropped : Nat

def PWalSegmentRot7Record (s : PWalSegmentRot7Stats) (ok : Bool) : PWalSegmentRot7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWalSegmentRot7Stats, ∀ ok : Bool,
    (PWalSegmentRot7Record s ok).accepted + (PWalSegmentRot7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

namespace Autoprize

structure PPromLabelCard7Stats where
  accepted : Nat
  dropped : Nat

def PPromLabelCard7Record (s : PPromLabelCard7Stats) (ok : Bool) : PPromLabelCard7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PPromLabelCard7Stats, ∀ ok : Bool,
    (PPromLabelCard7Record s ok).accepted + (PPromLabelCard7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

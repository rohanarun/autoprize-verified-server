namespace Autoprize

structure PWalRingTailWrap7Stats where
  accepted : Nat
  dropped : Nat

def PWalRingTailWrap7Record (s : PWalRingTailWrap7Stats) (ok : Bool) : PWalRingTailWrap7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWalRingTailWrap7Stats, ∀ ok : Bool,
    (PWalRingTailWrap7Record s ok).accepted + (PWalRingTailWrap7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

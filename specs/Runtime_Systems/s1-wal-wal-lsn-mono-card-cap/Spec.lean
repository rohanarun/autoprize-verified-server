namespace Autoprize

structure PWalLsnMono7Stats where
  accepted : Nat
  dropped : Nat

def PWalLsnMono7Record (s : PWalLsnMono7Stats) (ok : Bool) : PWalLsnMono7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWalLsnMono7Stats, ∀ ok : Bool,
    (PWalLsnMono7Record s ok).accepted + (PWalLsnMono7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

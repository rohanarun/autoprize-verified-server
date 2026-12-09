namespace Autoprize

structure PWalCompZstdFrame7Stats where
  accepted : Nat
  dropped : Nat

def PWalCompZstdFrame7Record (s : PWalCompZstdFrame7Stats) (ok : Bool) : PWalCompZstdFrame7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWalCompZstdFrame7Stats, ∀ ok : Bool,
    (PWalCompZstdFrame7Record s ok).accepted + (PWalCompZstdFrame7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

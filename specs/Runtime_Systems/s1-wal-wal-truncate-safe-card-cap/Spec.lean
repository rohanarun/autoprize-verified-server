namespace Autoprize

structure PWalTruncateSafe7Stats where
  accepted : Nat
  dropped : Nat

def PWalTruncateSafe7Record (s : PWalTruncateSafe7Stats) (ok : Bool) : PWalTruncateSafe7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWalTruncateSafe7Stats, ∀ ok : Bool,
    (PWalTruncateSafe7Record s ok).accepted + (PWalTruncateSafe7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

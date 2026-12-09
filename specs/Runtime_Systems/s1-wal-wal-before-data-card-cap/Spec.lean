namespace Autoprize

structure PWalBeforeData7Stats where
  accepted : Nat
  dropped : Nat

def PWalBeforeData7Record (s : PWalBeforeData7Stats) (ok : Bool) : PWalBeforeData7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWalBeforeData7Stats, ∀ ok : Bool,
    (PWalBeforeData7Record s ok).accepted + (PWalBeforeData7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

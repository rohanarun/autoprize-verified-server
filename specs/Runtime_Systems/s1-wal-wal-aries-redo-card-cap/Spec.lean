namespace Autoprize

structure PWalAriesRedo7Stats where
  accepted : Nat
  dropped : Nat

def PWalAriesRedo7Record (s : PWalAriesRedo7Stats) (ok : Bool) : PWalAriesRedo7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWalAriesRedo7Stats, ∀ ok : Bool,
    (PWalAriesRedo7Record s ok).accepted + (PWalAriesRedo7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

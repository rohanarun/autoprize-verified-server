namespace Autoprize

structure PWalFuzzyCkpt7Stats where
  accepted : Nat
  dropped : Nat

def PWalFuzzyCkpt7Record (s : PWalFuzzyCkpt7Stats) (ok : Bool) : PWalFuzzyCkpt7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWalFuzzyCkpt7Stats, ∀ ok : Bool,
    (PWalFuzzyCkpt7Record s ok).accepted + (PWalFuzzyCkpt7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

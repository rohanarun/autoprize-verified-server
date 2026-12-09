namespace Autoprize

structure PWalCrc32cFrame7Stats where
  accepted : Nat
  dropped : Nat

def PWalCrc32cFrame7Record (s : PWalCrc32cFrame7Stats) (ok : Bool) : PWalCrc32cFrame7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWalCrc32cFrame7Stats, ∀ ok : Bool,
    (PWalCrc32cFrame7Record s ok).accepted + (PWalCrc32cFrame7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

namespace Autoprize

structure PWalEncryptIvLsn7Stats where
  accepted : Nat
  dropped : Nat

def PWalEncryptIvLsn7Record (s : PWalEncryptIvLsn7Stats) (ok : Bool) : PWalEncryptIvLsn7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWalEncryptIvLsn7Stats, ∀ ok : Bool,
    (PWalEncryptIvLsn7Record s ok).accepted + (PWalEncryptIvLsn7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

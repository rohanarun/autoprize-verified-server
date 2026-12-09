namespace Autoprize

structure PWalFsyncBarrier7Stats where
  accepted : Nat
  dropped : Nat

def PWalFsyncBarrier7Record (s : PWalFsyncBarrier7Stats) (ok : Bool) : PWalFsyncBarrier7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWalFsyncBarrier7Stats, ∀ ok : Bool,
    (PWalFsyncBarrier7Record s ok).accepted + (PWalFsyncBarrier7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

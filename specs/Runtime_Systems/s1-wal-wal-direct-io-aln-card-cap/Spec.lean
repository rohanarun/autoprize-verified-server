namespace Autoprize

structure PWalDirectIoAln7Stats where
  accepted : Nat
  dropped : Nat

def PWalDirectIoAln7Record (s : PWalDirectIoAln7Stats) (ok : Bool) : PWalDirectIoAln7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWalDirectIoAln7Stats, ∀ ok : Bool,
    (PWalDirectIoAln7Record s ok).accepted + (PWalDirectIoAln7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

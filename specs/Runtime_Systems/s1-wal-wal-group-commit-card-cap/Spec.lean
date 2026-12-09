namespace Autoprize

structure PWalGroupCommit7Stats where
  accepted : Nat
  dropped : Nat

def PWalGroupCommit7Record (s : PWalGroupCommit7Stats) (ok : Bool) : PWalGroupCommit7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWalGroupCommit7Stats, ∀ ok : Bool,
    (PWalGroupCommit7Record s ok).accepted + (PWalGroupCommit7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

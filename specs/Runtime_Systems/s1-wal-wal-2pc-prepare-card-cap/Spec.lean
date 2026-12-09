namespace Autoprize

structure PWal2pcPrepare7Stats where
  accepted : Nat
  dropped : Nat

def PWal2pcPrepare7Record (s : PWal2pcPrepare7Stats) (ok : Bool) : PWal2pcPrepare7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWal2pcPrepare7Stats, ∀ ok : Bool,
    (PWal2pcPrepare7Record s ok).accepted + (PWal2pcPrepare7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

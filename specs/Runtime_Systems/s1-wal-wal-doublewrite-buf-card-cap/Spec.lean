namespace Autoprize

structure PWalDoublewriteBuf7Stats where
  accepted : Nat
  dropped : Nat

def PWalDoublewriteBuf7Record (s : PWalDoublewriteBuf7Stats) (ok : Bool) : PWalDoublewriteBuf7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWalDoublewriteBuf7Stats, ∀ ok : Bool,
    (PWalDoublewriteBuf7Record s ok).accepted + (PWalDoublewriteBuf7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

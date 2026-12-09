namespace Autoprize

structure PWalAriesUndo7Stats where
  accepted : Nat
  dropped : Nat

def PWalAriesUndo7Record (s : PWalAriesUndo7Stats) (ok : Bool) : PWalAriesUndo7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWalAriesUndo7Stats, ∀ ok : Bool,
    (PWalAriesUndo7Record s ok).accepted + (PWalAriesUndo7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

namespace Autoprize

structure PWalReplSlotPin7Stats where
  accepted : Nat
  dropped : Nat

def PWalReplSlotPin7Record (s : PWalReplSlotPin7Stats) (ok : Bool) : PWalReplSlotPin7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWalReplSlotPin7Stats, ∀ ok : Bool,
    (PWalReplSlotPin7Record s ok).accepted + (PWalReplSlotPin7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

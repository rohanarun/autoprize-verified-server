namespace Autoprize

structure PWalNvmeAtomic7Stats where
  accepted : Nat
  dropped : Nat

def PWalNvmeAtomic7Record (s : PWalNvmeAtomic7Stats) (ok : Bool) : PWalNvmeAtomic7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWalNvmeAtomic7Stats, ∀ ok : Bool,
    (PWalNvmeAtomic7Record s ok).accepted + (PWalNvmeAtomic7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

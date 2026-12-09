namespace Autoprize

structure PWalSubtxSavepoint7Stats where
  accepted : Nat
  dropped : Nat

def PWalSubtxSavepoint7Record (s : PWalSubtxSavepoint7Stats) (ok : Bool) : PWalSubtxSavepoint7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWalSubtxSavepoint7Stats, ∀ ok : Bool,
    (PWalSubtxSavepoint7Record s ok).accepted + (PWalSubtxSavepoint7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

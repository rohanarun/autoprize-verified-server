namespace Autoprize

structure PFeatureFlagBuck7Stats where
  accepted : Nat
  dropped : Nat

def PFeatureFlagBuck7Record (s : PFeatureFlagBuck7Stats) (ok : Bool) : PFeatureFlagBuck7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PFeatureFlagBuck7Stats, ∀ ok : Bool,
    (PFeatureFlagBuck7Record s ok).accepted + (PFeatureFlagBuck7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

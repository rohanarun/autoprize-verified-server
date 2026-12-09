namespace Autoprize

structure PConfigGenMono7Stats where
  accepted : Nat
  dropped : Nat

def PConfigGenMono7Record (s : PConfigGenMono7Stats) (ok : Bool) : PConfigGenMono7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PConfigGenMono7Stats, ∀ ok : Bool,
    (PConfigGenMono7Record s ok).accepted + (PConfigGenMono7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

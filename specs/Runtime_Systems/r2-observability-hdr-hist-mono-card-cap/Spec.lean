namespace Autoprize

structure PHdrHistMono7Stats where
  accepted : Nat
  dropped : Nat

def PHdrHistMono7Record (s : PHdrHistMono7Stats) (ok : Bool) : PHdrHistMono7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PHdrHistMono7Stats, ∀ ok : Bool,
    (PHdrHistMono7Record s ok).accepted + (PHdrHistMono7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

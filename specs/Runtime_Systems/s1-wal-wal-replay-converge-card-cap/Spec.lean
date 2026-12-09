namespace Autoprize

structure PWalReplayConverge7Stats where
  accepted : Nat
  dropped : Nat

def PWalReplayConverge7Record (s : PWalReplayConverge7Stats) (ok : Bool) : PWalReplayConverge7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PWalReplayConverge7Stats, ∀ ok : Bool,
    (PWalReplayConverge7Record s ok).accepted + (PWalReplayConverge7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

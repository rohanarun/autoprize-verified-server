namespace Autoprize

structure PLogRingDropCnt7Stats where
  accepted : Nat
  dropped : Nat

def PLogRingDropCnt7Record (s : PLogRingDropCnt7Stats) (ok : Bool) : PLogRingDropCnt7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PLogRingDropCnt7Stats, ∀ ok : Bool,
    (PLogRingDropCnt7Record s ok).accepted + (PLogRingDropCnt7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

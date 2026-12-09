namespace Autoprize

structure PAlertDedupWin7Stats where
  accepted : Nat
  dropped : Nat

def PAlertDedupWin7Record (s : PAlertDedupWin7Stats) (ok : Bool) : PAlertDedupWin7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PAlertDedupWin7Stats, ∀ ok : Bool,
    (PAlertDedupWin7Record s ok).accepted + (PAlertDedupWin7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

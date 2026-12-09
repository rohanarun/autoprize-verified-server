namespace Autoprize

structure PAuditHashChain7Stats where
  accepted : Nat
  dropped : Nat

def PAuditHashChain7Record (s : PAuditHashChain7Stats) (ok : Bool) : PAuditHashChain7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PAuditHashChain7Stats, ∀ ok : Bool,
    (PAuditHashChain7Record s ok).accepted + (PAuditHashChain7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize

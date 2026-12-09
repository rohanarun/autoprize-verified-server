namespace Autoprize

structure PE2eAuditChainEnd6Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2eAuditChainEnd6Shutdown (n : PE2eAuditChainEnd6Node) : PE2eAuditChainEnd6Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2eAuditChainEnd6Node,
    (PE2eAuditChainEnd6Shutdown n).inflight = 0 ∧
    (PE2eAuditChainEnd6Shutdown n).committed ≤ (PE2eAuditChainEnd6Shutdown n).flushed

end Autoprize

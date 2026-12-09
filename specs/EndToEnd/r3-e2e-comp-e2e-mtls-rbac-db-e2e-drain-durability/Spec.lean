namespace Autoprize

structure PE2eMtlsRbacDb6Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2eMtlsRbacDb6Shutdown (n : PE2eMtlsRbacDb6Node) : PE2eMtlsRbacDb6Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2eMtlsRbacDb6Node,
    (PE2eMtlsRbacDb6Shutdown n).inflight = 0 ∧
    (PE2eMtlsRbacDb6Shutdown n).committed ≤ (PE2eMtlsRbacDb6Shutdown n).flushed

end Autoprize

namespace Autoprize

structure PE2ePqTlsExporter6Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2ePqTlsExporter6Shutdown (n : PE2ePqTlsExporter6Node) : PE2ePqTlsExporter6Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2ePqTlsExporter6Node,
    (PE2ePqTlsExporter6Shutdown n).inflight = 0 ∧
    (PE2ePqTlsExporter6Shutdown n).committed ≤ (PE2ePqTlsExporter6Shutdown n).flushed

end Autoprize

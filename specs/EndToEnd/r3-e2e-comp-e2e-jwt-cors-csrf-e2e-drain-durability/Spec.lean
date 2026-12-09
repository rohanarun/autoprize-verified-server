namespace Autoprize

structure PE2eJwtCorsCsrf6Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2eJwtCorsCsrf6Shutdown (n : PE2eJwtCorsCsrf6Node) : PE2eJwtCorsCsrf6Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2eJwtCorsCsrf6Node,
    (PE2eJwtCorsCsrf6Shutdown n).inflight = 0 ∧
    (PE2eJwtCorsCsrf6Shutdown n).committed ≤ (PE2eJwtCorsCsrf6Shutdown n).flushed

end Autoprize

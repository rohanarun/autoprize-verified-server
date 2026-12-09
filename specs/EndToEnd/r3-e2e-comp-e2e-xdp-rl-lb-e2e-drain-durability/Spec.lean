namespace Autoprize

structure PE2eXdpRlLb6Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2eXdpRlLb6Shutdown (n : PE2eXdpRlLb6Node) : PE2eXdpRlLb6Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2eXdpRlLb6Node,
    (PE2eXdpRlLb6Shutdown n).inflight = 0 ∧
    (PE2eXdpRlLb6Shutdown n).committed ≤ (PE2eXdpRlLb6Shutdown n).flushed

end Autoprize

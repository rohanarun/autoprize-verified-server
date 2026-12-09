namespace Autoprize

structure PE2eBackpressFull6Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2eBackpressFull6Shutdown (n : PE2eBackpressFull6Node) : PE2eBackpressFull6Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2eBackpressFull6Node,
    (PE2eBackpressFull6Shutdown n).inflight = 0 ∧
    (PE2eBackpressFull6Shutdown n).committed ≤ (PE2eBackpressFull6Shutdown n).flushed

end Autoprize

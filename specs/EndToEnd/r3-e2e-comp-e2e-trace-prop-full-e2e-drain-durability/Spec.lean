namespace Autoprize

structure PE2eTracePropFull6Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2eTracePropFull6Shutdown (n : PE2eTracePropFull6Node) : PE2eTracePropFull6Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2eTracePropFull6Node,
    (PE2eTracePropFull6Shutdown n).inflight = 0 ∧
    (PE2eTracePropFull6Shutdown n).committed ≤ (PE2eTracePropFull6Shutdown n).flushed

end Autoprize

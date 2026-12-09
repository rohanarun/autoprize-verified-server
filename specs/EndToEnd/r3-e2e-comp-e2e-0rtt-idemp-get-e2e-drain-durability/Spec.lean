namespace Autoprize

structure PE2e0rttIdempGet6Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2e0rttIdempGet6Shutdown (n : PE2e0rttIdempGet6Node) : PE2e0rttIdempGet6Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2e0rttIdempGet6Node,
    (PE2e0rttIdempGet6Shutdown n).inflight = 0 ∧
    (PE2e0rttIdempGet6Shutdown n).committed ≤ (PE2e0rttIdempGet6Shutdown n).flushed

end Autoprize

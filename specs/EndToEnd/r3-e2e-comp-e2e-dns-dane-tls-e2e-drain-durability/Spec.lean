namespace Autoprize

structure PE2eDnsDaneTls6Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2eDnsDaneTls6Shutdown (n : PE2eDnsDaneTls6Node) : PE2eDnsDaneTls6Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2eDnsDaneTls6Node,
    (PE2eDnsDaneTls6Shutdown n).inflight = 0 ∧
    (PE2eDnsDaneTls6Shutdown n).committed ≤ (PE2eDnsDaneTls6Shutdown n).flushed

end Autoprize

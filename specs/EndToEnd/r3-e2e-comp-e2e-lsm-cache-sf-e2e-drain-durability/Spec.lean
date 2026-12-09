namespace Autoprize

structure PE2eLsmCacheSf6Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2eLsmCacheSf6Shutdown (n : PE2eLsmCacheSf6Node) : PE2eLsmCacheSf6Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2eLsmCacheSf6Node,
    (PE2eLsmCacheSf6Shutdown n).inflight = 0 ∧
    (PE2eLsmCacheSf6Shutdown n).committed ≤ (PE2eLsmCacheSf6Shutdown n).flushed

end Autoprize

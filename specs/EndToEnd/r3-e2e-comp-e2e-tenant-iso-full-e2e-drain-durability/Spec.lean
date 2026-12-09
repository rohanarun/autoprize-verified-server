namespace Autoprize

structure PE2eTenantIsoFull6Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2eTenantIsoFull6Shutdown (n : PE2eTenantIsoFull6Node) : PE2eTenantIsoFull6Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2eTenantIsoFull6Node,
    (PE2eTenantIsoFull6Shutdown n).inflight = 0 ∧
    (PE2eTenantIsoFull6Shutdown n).committed ≤ (PE2eTenantIsoFull6Shutdown n).flushed

end Autoprize

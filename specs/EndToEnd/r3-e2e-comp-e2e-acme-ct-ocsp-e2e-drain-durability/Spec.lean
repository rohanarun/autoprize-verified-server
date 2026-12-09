namespace Autoprize

structure PE2eAcmeCtOcsp6Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2eAcmeCtOcsp6Shutdown (n : PE2eAcmeCtOcsp6Node) : PE2eAcmeCtOcsp6Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2eAcmeCtOcsp6Node,
    (PE2eAcmeCtOcsp6Shutdown n).inflight = 0 ∧
    (PE2eAcmeCtOcsp6Shutdown n).committed ≤ (PE2eAcmeCtOcsp6Shutdown n).flushed

end Autoprize

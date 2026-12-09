namespace Autoprize

structure PE2eDrainZeroLoss6Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2eDrainZeroLoss6Shutdown (n : PE2eDrainZeroLoss6Node) : PE2eDrainZeroLoss6Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2eDrainZeroLoss6Node,
    (PE2eDrainZeroLoss6Shutdown n).inflight = 0 ∧
    (PE2eDrainZeroLoss6Shutdown n).committed ≤ (PE2eDrainZeroLoss6Shutdown n).flushed

end Autoprize

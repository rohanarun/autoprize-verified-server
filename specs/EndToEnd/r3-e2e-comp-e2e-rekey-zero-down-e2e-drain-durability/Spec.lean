namespace Autoprize

structure PE2eRekeyZeroDown6Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2eRekeyZeroDown6Shutdown (n : PE2eRekeyZeroDown6Node) : PE2eRekeyZeroDown6Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2eRekeyZeroDown6Node,
    (PE2eRekeyZeroDown6Shutdown n).inflight = 0 ∧
    (PE2eRekeyZeroDown6Shutdown n).committed ≤ (PE2eRekeyZeroDown6Shutdown n).flushed

end Autoprize

namespace Autoprize

structure PE2eQuicH3Grpc6Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2eQuicH3Grpc6Shutdown (n : PE2eQuicH3Grpc6Node) : PE2eQuicH3Grpc6Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2eQuicH3Grpc6Node,
    (PE2eQuicH3Grpc6Shutdown n).inflight = 0 ∧
    (PE2eQuicH3Grpc6Shutdown n).committed ≤ (PE2eQuicH3Grpc6Shutdown n).flushed

end Autoprize

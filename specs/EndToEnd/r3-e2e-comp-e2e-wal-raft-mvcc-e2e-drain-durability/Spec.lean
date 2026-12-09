namespace Autoprize

structure PE2eWalRaftMvcc6Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2eWalRaftMvcc6Shutdown (n : PE2eWalRaftMvcc6Node) : PE2eWalRaftMvcc6Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2eWalRaftMvcc6Node,
    (PE2eWalRaftMvcc6Shutdown n).inflight = 0 ∧
    (PE2eWalRaftMvcc6Shutdown n).committed ≤ (PE2eWalRaftMvcc6Shutdown n).flushed

end Autoprize

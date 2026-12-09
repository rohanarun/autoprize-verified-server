namespace Autoprize

structure PE2eCbRetryIdemp6Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2eCbRetryIdemp6Shutdown (n : PE2eCbRetryIdemp6Node) : PE2eCbRetryIdemp6Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2eCbRetryIdemp6Node,
    (PE2eCbRetryIdemp6Shutdown n).inflight = 0 ∧
    (PE2eCbRetryIdemp6Shutdown n).committed ≤ (PE2eCbRetryIdemp6Shutdown n).flushed

end Autoprize

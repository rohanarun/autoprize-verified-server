namespace Autoprize

structure PE2eWafH1Proxy6Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2eWafH1Proxy6Shutdown (n : PE2eWafH1Proxy6Node) : PE2eWafH1Proxy6Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2eWafH1Proxy6Node,
    (PE2eWafH1Proxy6Shutdown n).inflight = 0 ∧
    (PE2eWafH1Proxy6Shutdown n).committed ≤ (PE2eWafH1Proxy6Shutdown n).flushed

end Autoprize

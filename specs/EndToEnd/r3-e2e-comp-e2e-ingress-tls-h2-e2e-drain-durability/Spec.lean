namespace Autoprize

structure PE2eIngressTlsH26Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2eIngressTlsH26Shutdown (n : PE2eIngressTlsH26Node) : PE2eIngressTlsH26Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2eIngressTlsH26Node,
    (PE2eIngressTlsH26Shutdown n).inflight = 0 ∧
    (PE2eIngressTlsH26Shutdown n).committed ≤ (PE2eIngressTlsH26Shutdown n).flushed

end Autoprize

namespace Autoprize

structure PE2eCrashRecFull6Node where
  committed : Nat
  flushed : Nat
  inflight : Nat

def PE2eCrashRecFull6Shutdown (n : PE2eCrashRecFull6Node) : PE2eCrashRecFull6Node :=
  { committed := n.committed, flushed := max n.flushed n.committed, inflight := 0 }

def Statement : Prop :=
  ∀ n : PE2eCrashRecFull6Node,
    (PE2eCrashRecFull6Shutdown n).inflight = 0 ∧
    (PE2eCrashRecFull6Shutdown n).committed ≤ (PE2eCrashRecFull6Shutdown n).flushed

end Autoprize

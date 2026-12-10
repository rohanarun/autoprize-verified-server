namespace Autoprize

structure PZ1ClosureFullCacheLsm7Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFullCacheLsm7Stop (s : PZ1ClosureFullCacheLsm7Server) : PZ1ClosureFullCacheLsm7Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFullCacheLsm7Server,
    (PZ1ClosureFullCacheLsm7Stop s).ready = false ∧ (PZ1ClosureFullCacheLsm7Stop s).inflight = 0 ∧
    (PZ1ClosureFullCacheLsm7Stop s).committed ≤ (PZ1ClosureFullCacheLsm7Stop s).flushed

end Autoprize

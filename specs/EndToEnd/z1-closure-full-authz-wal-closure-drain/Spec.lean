namespace Autoprize

structure PZ1ClosureFullAuthzWal7Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFullAuthzWal7Stop (s : PZ1ClosureFullAuthzWal7Server) : PZ1ClosureFullAuthzWal7Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFullAuthzWal7Server,
    (PZ1ClosureFullAuthzWal7Stop s).ready = false ∧ (PZ1ClosureFullAuthzWal7Stop s).inflight = 0 ∧
    (PZ1ClosureFullAuthzWal7Stop s).committed ≤ (PZ1ClosureFullAuthzWal7Stop s).flushed

end Autoprize

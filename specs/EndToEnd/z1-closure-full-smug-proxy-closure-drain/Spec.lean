namespace Autoprize

structure PZ1ClosureFullSmugProxy7Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFullSmugProxy7Stop (s : PZ1ClosureFullSmugProxy7Server) : PZ1ClosureFullSmugProxy7Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFullSmugProxy7Server,
    (PZ1ClosureFullSmugProxy7Stop s).ready = false ∧ (PZ1ClosureFullSmugProxy7Stop s).inflight = 0 ∧
    (PZ1ClosureFullSmugProxy7Stop s).committed ≤ (PZ1ClosureFullSmugProxy7Stop s).flushed

end Autoprize

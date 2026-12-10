namespace Autoprize

structure PZ1ClosureFullMemRefine7Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFullMemRefine7Stop (s : PZ1ClosureFullMemRefine7Server) : PZ1ClosureFullMemRefine7Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFullMemRefine7Server,
    (PZ1ClosureFullMemRefine7Stop s).ready = false ∧ (PZ1ClosureFullMemRefine7Stop s).inflight = 0 ∧
    (PZ1ClosureFullMemRefine7Stop s).committed ≤ (PZ1ClosureFullMemRefine7Stop s).flushed

end Autoprize

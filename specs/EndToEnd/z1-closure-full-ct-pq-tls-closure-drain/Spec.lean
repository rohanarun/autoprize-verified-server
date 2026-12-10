namespace Autoprize

structure PZ1ClosureFullCtPqTls7Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFullCtPqTls7Stop (s : PZ1ClosureFullCtPqTls7Server) : PZ1ClosureFullCtPqTls7Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFullCtPqTls7Server,
    (PZ1ClosureFullCtPqTls7Stop s).ready = false ∧ (PZ1ClosureFullCtPqTls7Stop s).inflight = 0 ∧
    (PZ1ClosureFullCtPqTls7Stop s).committed ≤ (PZ1ClosureFullCtPqTls7Stop s).flushed

end Autoprize

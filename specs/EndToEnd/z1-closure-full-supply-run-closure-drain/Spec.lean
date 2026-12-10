namespace Autoprize

structure PZ1ClosureFullSupplyRun7Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFullSupplyRun7Stop (s : PZ1ClosureFullSupplyRun7Server) : PZ1ClosureFullSupplyRun7Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFullSupplyRun7Server,
    (PZ1ClosureFullSupplyRun7Stop s).ready = false ∧ (PZ1ClosureFullSupplyRun7Stop s).inflight = 0 ∧
    (PZ1ClosureFullSupplyRun7Stop s).committed ≤ (PZ1ClosureFullSupplyRun7Stop s).flushed

end Autoprize

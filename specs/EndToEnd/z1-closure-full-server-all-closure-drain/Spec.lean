namespace Autoprize

structure PZ1ClosureFullServerAll7Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFullServerAll7Stop (s : PZ1ClosureFullServerAll7Server) : PZ1ClosureFullServerAll7Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFullServerAll7Server,
    (PZ1ClosureFullServerAll7Stop s).ready = false ∧ (PZ1ClosureFullServerAll7Stop s).inflight = 0 ∧
    (PZ1ClosureFullServerAll7Stop s).committed ≤ (PZ1ClosureFullServerAll7Stop s).flushed

end Autoprize

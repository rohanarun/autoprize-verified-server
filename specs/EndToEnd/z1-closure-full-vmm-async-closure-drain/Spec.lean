namespace Autoprize

structure PZ1ClosureFullVmmAsync7Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFullVmmAsync7Stop (s : PZ1ClosureFullVmmAsync7Server) : PZ1ClosureFullVmmAsync7Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFullVmmAsync7Server,
    (PZ1ClosureFullVmmAsync7Stop s).ready = false ∧ (PZ1ClosureFullVmmAsync7Stop s).inflight = 0 ∧
    (PZ1ClosureFullVmmAsync7Stop s).committed ≤ (PZ1ClosureFullVmmAsync7Stop s).flushed

end Autoprize

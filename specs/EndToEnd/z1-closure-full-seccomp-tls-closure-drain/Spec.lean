namespace Autoprize

structure PZ1ClosureFullSeccompTls7Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFullSeccompTls7Stop (s : PZ1ClosureFullSeccompTls7Server) : PZ1ClosureFullSeccompTls7Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFullSeccompTls7Server,
    (PZ1ClosureFullSeccompTls7Stop s).ready = false ∧ (PZ1ClosureFullSeccompTls7Stop s).inflight = 0 ∧
    (PZ1ClosureFullSeccompTls7Stop s).committed ≤ (PZ1ClosureFullSeccompTls7Stop s).flushed

end Autoprize

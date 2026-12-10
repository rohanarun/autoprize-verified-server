namespace Autoprize

structure PZ1ClosureFullObsAudit7Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFullObsAudit7Stop (s : PZ1ClosureFullObsAudit7Server) : PZ1ClosureFullObsAudit7Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFullObsAudit7Server,
    (PZ1ClosureFullObsAudit7Stop s).ready = false ∧ (PZ1ClosureFullObsAudit7Stop s).inflight = 0 ∧
    (PZ1ClosureFullObsAudit7Stop s).committed ≤ (PZ1ClosureFullObsAudit7Stop s).flushed

end Autoprize

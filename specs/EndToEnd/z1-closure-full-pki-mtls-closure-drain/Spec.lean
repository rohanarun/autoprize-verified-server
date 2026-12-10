namespace Autoprize

structure PZ1ClosureFullPkiMtls7Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFullPkiMtls7Stop (s : PZ1ClosureFullPkiMtls7Server) : PZ1ClosureFullPkiMtls7Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFullPkiMtls7Server,
    (PZ1ClosureFullPkiMtls7Stop s).ready = false ∧ (PZ1ClosureFullPkiMtls7Stop s).inflight = 0 ∧
    (PZ1ClosureFullPkiMtls7Stop s).committed ≤ (PZ1ClosureFullPkiMtls7Stop s).flushed

end Autoprize

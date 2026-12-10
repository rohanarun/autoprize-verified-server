namespace Autoprize

structure PZ1ClosureFullHaDrain7Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFullHaDrain7Stop (s : PZ1ClosureFullHaDrain7Server) : PZ1ClosureFullHaDrain7Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFullHaDrain7Server,
    (PZ1ClosureFullHaDrain7Stop s).ready = false ∧ (PZ1ClosureFullHaDrain7Stop s).inflight = 0 ∧
    (PZ1ClosureFullHaDrain7Stop s).committed ≤ (PZ1ClosureFullHaDrain7Stop s).flushed

end Autoprize

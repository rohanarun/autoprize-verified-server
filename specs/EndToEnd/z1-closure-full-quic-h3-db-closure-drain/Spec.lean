namespace Autoprize

structure PZ1ClosureFullQuicH3Db7Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFullQuicH3Db7Stop (s : PZ1ClosureFullQuicH3Db7Server) : PZ1ClosureFullQuicH3Db7Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFullQuicH3Db7Server,
    (PZ1ClosureFullQuicH3Db7Stop s).ready = false ∧ (PZ1ClosureFullQuicH3Db7Stop s).inflight = 0 ∧
    (PZ1ClosureFullQuicH3Db7Stop s).committed ≤ (PZ1ClosureFullQuicH3Db7Stop s).flushed

end Autoprize

namespace Autoprize

structure PZ1ClosureFullRaftFence7Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFullRaftFence7Stop (s : PZ1ClosureFullRaftFence7Server) : PZ1ClosureFullRaftFence7Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFullRaftFence7Server,
    (PZ1ClosureFullRaftFence7Stop s).ready = false ∧ (PZ1ClosureFullRaftFence7Stop s).inflight = 0 ∧
    (PZ1ClosureFullRaftFence7Stop s).committed ≤ (PZ1ClosureFullRaftFence7Stop s).flushed

end Autoprize

namespace Autoprize

structure PZ1ClosureFullMsgEos7Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFullMsgEos7Stop (s : PZ1ClosureFullMsgEos7Server) : PZ1ClosureFullMsgEos7Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFullMsgEos7Server,
    (PZ1ClosureFullMsgEos7Stop s).ready = false ∧ (PZ1ClosureFullMsgEos7Stop s).inflight = 0 ∧
    (PZ1ClosureFullMsgEos7Stop s).committed ≤ (PZ1ClosureFullMsgEos7Stop s).flushed

end Autoprize

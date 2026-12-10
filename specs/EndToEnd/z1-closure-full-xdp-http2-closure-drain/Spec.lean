namespace Autoprize

structure PZ1ClosureFullXdpHttp27Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFullXdpHttp27Stop (s : PZ1ClosureFullXdpHttp27Server) : PZ1ClosureFullXdpHttp27Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFullXdpHttp27Server,
    (PZ1ClosureFullXdpHttp27Stop s).ready = false ∧ (PZ1ClosureFullXdpHttp27Stop s).inflight = 0 ∧
    (PZ1ClosureFullXdpHttp27Stop s).committed ≤ (PZ1ClosureFullXdpHttp27Stop s).flushed

end Autoprize

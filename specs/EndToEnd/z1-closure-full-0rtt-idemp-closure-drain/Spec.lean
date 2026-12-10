namespace Autoprize

structure PZ1ClosureFull0rttIdemp7Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFull0rttIdemp7Stop (s : PZ1ClosureFull0rttIdemp7Server) : PZ1ClosureFull0rttIdemp7Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFull0rttIdemp7Server,
    (PZ1ClosureFull0rttIdemp7Stop s).ready = false ∧ (PZ1ClosureFull0rttIdemp7Stop s).inflight = 0 ∧
    (PZ1ClosureFull0rttIdemp7Stop s).committed ≤ (PZ1ClosureFull0rttIdemp7Stop s).flushed

end Autoprize

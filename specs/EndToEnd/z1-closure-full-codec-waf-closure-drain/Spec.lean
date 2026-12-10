namespace Autoprize

structure PZ1ClosureFullCodecWaf7Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFullCodecWaf7Stop (s : PZ1ClosureFullCodecWaf7Server) : PZ1ClosureFullCodecWaf7Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFullCodecWaf7Server,
    (PZ1ClosureFullCodecWaf7Stop s).ready = false ∧ (PZ1ClosureFullCodecWaf7Stop s).inflight = 0 ∧
    (PZ1ClosureFullCodecWaf7Stop s).committed ≤ (PZ1ClosureFullCodecWaf7Stop s).flushed

end Autoprize

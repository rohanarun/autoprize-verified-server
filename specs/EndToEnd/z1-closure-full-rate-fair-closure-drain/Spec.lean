namespace Autoprize

structure PZ1ClosureFullRateFair7Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFullRateFair7Stop (s : PZ1ClosureFullRateFair7Server) : PZ1ClosureFullRateFair7Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFullRateFair7Server,
    (PZ1ClosureFullRateFair7Stop s).ready = false ∧ (PZ1ClosureFullRateFair7Stop s).inflight = 0 ∧
    (PZ1ClosureFullRateFair7Stop s).committed ≤ (PZ1ClosureFullRateFair7Stop s).flushed

end Autoprize

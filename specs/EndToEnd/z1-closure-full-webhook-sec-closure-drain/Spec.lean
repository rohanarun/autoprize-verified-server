namespace Autoprize

structure PZ1ClosureFullWebhookSec7Server where
  inflight : Nat
  committed : Nat
  flushed : Nat
  ready : Bool

def PZ1ClosureFullWebhookSec7Stop (s : PZ1ClosureFullWebhookSec7Server) : PZ1ClosureFullWebhookSec7Server :=
  { inflight := 0, committed := s.committed, flushed := max s.flushed s.committed, ready := false }

def Statement : Prop :=
  ∀ s : PZ1ClosureFullWebhookSec7Server,
    (PZ1ClosureFullWebhookSec7Stop s).ready = false ∧ (PZ1ClosureFullWebhookSec7Stop s).inflight = 0 ∧
    (PZ1ClosureFullWebhookSec7Stop s).committed ≤ (PZ1ClosureFullWebhookSec7Stop s).flushed

end Autoprize

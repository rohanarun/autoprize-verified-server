namespace Autoprize

structure PZ1ClosureFullWebhookSec9State where
  muts : Nat
  audits : Nat

def PZ1ClosureFullWebhookSec9Step (s : PZ1ClosureFullWebhookSec9State) (isMut : Bool) : PZ1ClosureFullWebhookSec9State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFullWebhookSec9Run (s : PZ1ClosureFullWebhookSec9State) (reqs : List Bool) : PZ1ClosureFullWebhookSec9State := reqs.foldl PZ1ClosureFullWebhookSec9Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFullWebhookSec9State, s.muts ≤ s.audits →
    (PZ1ClosureFullWebhookSec9Run s reqs).muts ≤ (PZ1ClosureFullWebhookSec9Run s reqs).audits

end Autoprize

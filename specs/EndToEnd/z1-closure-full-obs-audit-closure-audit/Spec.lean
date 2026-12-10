namespace Autoprize

structure PZ1ClosureFullObsAudit9State where
  muts : Nat
  audits : Nat

def PZ1ClosureFullObsAudit9Step (s : PZ1ClosureFullObsAudit9State) (isMut : Bool) : PZ1ClosureFullObsAudit9State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFullObsAudit9Run (s : PZ1ClosureFullObsAudit9State) (reqs : List Bool) : PZ1ClosureFullObsAudit9State := reqs.foldl PZ1ClosureFullObsAudit9Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFullObsAudit9State, s.muts ≤ s.audits →
    (PZ1ClosureFullObsAudit9Run s reqs).muts ≤ (PZ1ClosureFullObsAudit9Run s reqs).audits

end Autoprize

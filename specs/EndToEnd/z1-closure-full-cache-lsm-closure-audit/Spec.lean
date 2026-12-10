namespace Autoprize

structure PZ1ClosureFullCacheLsm9State where
  muts : Nat
  audits : Nat

def PZ1ClosureFullCacheLsm9Step (s : PZ1ClosureFullCacheLsm9State) (isMut : Bool) : PZ1ClosureFullCacheLsm9State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFullCacheLsm9Run (s : PZ1ClosureFullCacheLsm9State) (reqs : List Bool) : PZ1ClosureFullCacheLsm9State := reqs.foldl PZ1ClosureFullCacheLsm9Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFullCacheLsm9State, s.muts ≤ s.audits →
    (PZ1ClosureFullCacheLsm9Run s reqs).muts ≤ (PZ1ClosureFullCacheLsm9Run s reqs).audits

end Autoprize

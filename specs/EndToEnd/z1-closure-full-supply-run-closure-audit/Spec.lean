namespace Autoprize

structure PZ1ClosureFullSupplyRun9State where
  muts : Nat
  audits : Nat

def PZ1ClosureFullSupplyRun9Step (s : PZ1ClosureFullSupplyRun9State) (isMut : Bool) : PZ1ClosureFullSupplyRun9State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFullSupplyRun9Run (s : PZ1ClosureFullSupplyRun9State) (reqs : List Bool) : PZ1ClosureFullSupplyRun9State := reqs.foldl PZ1ClosureFullSupplyRun9Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFullSupplyRun9State, s.muts ≤ s.audits →
    (PZ1ClosureFullSupplyRun9Run s reqs).muts ≤ (PZ1ClosureFullSupplyRun9Run s reqs).audits

end Autoprize

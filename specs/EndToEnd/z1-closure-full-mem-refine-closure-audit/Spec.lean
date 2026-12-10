namespace Autoprize

structure PZ1ClosureFullMemRefine9State where
  muts : Nat
  audits : Nat

def PZ1ClosureFullMemRefine9Step (s : PZ1ClosureFullMemRefine9State) (isMut : Bool) : PZ1ClosureFullMemRefine9State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFullMemRefine9Run (s : PZ1ClosureFullMemRefine9State) (reqs : List Bool) : PZ1ClosureFullMemRefine9State := reqs.foldl PZ1ClosureFullMemRefine9Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFullMemRefine9State, s.muts ≤ s.audits →
    (PZ1ClosureFullMemRefine9Run s reqs).muts ≤ (PZ1ClosureFullMemRefine9Run s reqs).audits

end Autoprize

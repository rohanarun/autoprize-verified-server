namespace Autoprize

structure PZ1ClosureFullRateFair9State where
  muts : Nat
  audits : Nat

def PZ1ClosureFullRateFair9Step (s : PZ1ClosureFullRateFair9State) (isMut : Bool) : PZ1ClosureFullRateFair9State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFullRateFair9Run (s : PZ1ClosureFullRateFair9State) (reqs : List Bool) : PZ1ClosureFullRateFair9State := reqs.foldl PZ1ClosureFullRateFair9Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFullRateFair9State, s.muts ≤ s.audits →
    (PZ1ClosureFullRateFair9Run s reqs).muts ≤ (PZ1ClosureFullRateFair9Run s reqs).audits

end Autoprize

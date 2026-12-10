namespace Autoprize

structure PZ1ClosureFullSmugProxy9State where
  muts : Nat
  audits : Nat

def PZ1ClosureFullSmugProxy9Step (s : PZ1ClosureFullSmugProxy9State) (isMut : Bool) : PZ1ClosureFullSmugProxy9State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFullSmugProxy9Run (s : PZ1ClosureFullSmugProxy9State) (reqs : List Bool) : PZ1ClosureFullSmugProxy9State := reqs.foldl PZ1ClosureFullSmugProxy9Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFullSmugProxy9State, s.muts ≤ s.audits →
    (PZ1ClosureFullSmugProxy9Run s reqs).muts ≤ (PZ1ClosureFullSmugProxy9Run s reqs).audits

end Autoprize

namespace Autoprize

structure PZ1ClosureFullRaftFence9State where
  muts : Nat
  audits : Nat

def PZ1ClosureFullRaftFence9Step (s : PZ1ClosureFullRaftFence9State) (isMut : Bool) : PZ1ClosureFullRaftFence9State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFullRaftFence9Run (s : PZ1ClosureFullRaftFence9State) (reqs : List Bool) : PZ1ClosureFullRaftFence9State := reqs.foldl PZ1ClosureFullRaftFence9Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFullRaftFence9State, s.muts ≤ s.audits →
    (PZ1ClosureFullRaftFence9Run s reqs).muts ≤ (PZ1ClosureFullRaftFence9Run s reqs).audits

end Autoprize

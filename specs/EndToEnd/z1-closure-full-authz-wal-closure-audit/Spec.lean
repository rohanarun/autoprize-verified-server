namespace Autoprize

structure PZ1ClosureFullAuthzWal9State where
  muts : Nat
  audits : Nat

def PZ1ClosureFullAuthzWal9Step (s : PZ1ClosureFullAuthzWal9State) (isMut : Bool) : PZ1ClosureFullAuthzWal9State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFullAuthzWal9Run (s : PZ1ClosureFullAuthzWal9State) (reqs : List Bool) : PZ1ClosureFullAuthzWal9State := reqs.foldl PZ1ClosureFullAuthzWal9Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFullAuthzWal9State, s.muts ≤ s.audits →
    (PZ1ClosureFullAuthzWal9Run s reqs).muts ≤ (PZ1ClosureFullAuthzWal9Run s reqs).audits

end Autoprize
